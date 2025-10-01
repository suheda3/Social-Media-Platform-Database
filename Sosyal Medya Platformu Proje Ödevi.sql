CREATE DATABASE Sosyal_Medya3DB;
GO

USE Sosyal_Medya3DB;
GO

----------------------------------
-- TABLOLARIN OLUÞTURULMASI
----------------------------------

--DROP TABLE IF EXISTS gonderi_etiket, etiket, mesaj, arkadaslik, begeni, yorum, gonderi, kullanici;


-- Kullanýcýlar Tablosu
-- 
CREATE TABLE kullanici (
    id INT PRIMARY KEY IDENTITY(1,1), 
    ad VARCHAR(50),
    soyad VARCHAR(50),
	k_adi VARCHAR (50),
    parola VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    kayit_tarihi DATE
);

-- Kullanýcý-Ayar Tablosu
-- Her kulanýcý tablosunda sadece bir ayar kaydý olabilir. (1:1)
CREATE TABLE kullanici_ayar (  
    id INT PRIMARY KEY IDENTITY(1,1),
    kullanici_id INT,
    gizlilik_ayari TINYINT,
	bildirim_ayari TINYINT,
    FOREIGN KEY (kullanici_id) REFERENCES kullanici(id)
	  ON DELETE CASCADE
	  ON UPDATE CASCADE
);


-- Gönderiler Tablosu
-- bir kulanýcý birçok gönderi paylaþabilir.(1:N)
CREATE TABLE gonderi (
    id INT PRIMARY KEY IDENTITY(1,1),  
    kullanici_id INT,
    icerik TEXT,
    tarih DATE,
    FOREIGN KEY (kullanici_id) REFERENCES kullanici(id)
);

-- Yorumlar Tablosu
-- Bir gönderiye birçok yorum yapýlabilir(1:N)
CREATE TABLE yorum (
    id INT PRIMARY KEY IDENTITY(1,1),
    gonderi_id INT,
    kullanici_id INT,
    yorum TEXT,
    tarih DATE,
    FOREIGN KEY (gonderi_id) REFERENCES gonderi(id),
    FOREIGN KEY (kullanici_id) REFERENCES kullanici(id)
);

-- Beðeniler Tablosu
-- Bir gönderi birden fazla kiþi tarafýndan beðenilebilir(1:N)
CREATE TABLE begeni (
    id INT PRIMARY KEY IDENTITY(1,1),
    gonderi_id INT,
    kullanici_id INT,
    tarih DATE,
    FOREIGN KEY (gonderi_id) REFERENCES gonderi(id),
    FOREIGN KEY (kullanici_id) REFERENCES kullanici(id)
);

-- Arkadaþlýk Tablosu
CREATE TABLE arkadaslik (
    arkadaslik_id INT PRIMARY KEY IDENTITY(1,1),
    gonderen_id INT,
    alan_id INT,
    durum VARCHAR(30) DEFAULT  'kabul',
    tarih DATE,
    FOREIGN KEY (gonderen_id) REFERENCES kullanici(id),
    FOREIGN KEY (alan_id) REFERENCES kullanici(id)
);

-- Mesaj Tablosu
CREATE TABLE mesaj (
    id INT PRIMARY KEY IDENTITY(1,1),
    gonderen_id INT,
    alici_id INT,
    mesaj_metni TEXT,
    tarih DATE,
    FOREIGN KEY (gonderen_id) REFERENCES kullanici(id),
    FOREIGN KEY (alici_id) REFERENCES kullanici(id)
);

-- Etiket Tablosu
CREATE TABLE etiket (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad VARCHAR(50)
);

-- Gönderi-Etiket (N:M) Ýliþkisi için orta tablo
-- Bir gönderi birçok etikete sahip olabilir, Bir etiket birçok gönderide olabilir.
CREATE TABLE gonderi_etiket (
    gonderi_id INT,
    etiket_id INT,
    PRIMARY KEY (gonderi_id, etiket_id),
    FOREIGN KEY (gonderi_id) REFERENCES gonderi(id),
    FOREIGN KEY (etiket_id) REFERENCES etiket(id)
);

----------------------------
-- VERÝ EKLEME
----------------------------

-- Kullanýcýlar
INSERT INTO kullanici (ad, soyad,k_adi,email, kayit_tarihi,parola ) VALUES
('Ahmet', 'Yýlmaz','ahoyýlmo' ,'ahmet@gmail.com', '2024-01-01','12345'),
('Ayþe', 'Demir','aysedemiro', 'ayse@gmail.com', '2024-02-10','23456'),
('Mehmet', 'Kaya','memo7kaya', 'mehmet@gmail.com', '2024-03-15','ascdsf'),
('Zeynep', 'Aydýn', 'zeynebiyeayo','zeynep@gmail.com', '2024-01-20','dfghg'),
('Ali', 'Þahin', 'aloþa87','ali@gmail.com', '2024-04-01','puþkalalku'),
('Elif', 'Koç', 'elifkoçaaa41','elif@gmail.com', '2024-04-05','63iþlý'),
('Mert', 'Aslan', 'merdoaslana33','mert@gmail.com', '2024-05-01','poki65'),
('Fatma', 'Güneþ','fatoþgüneþþþ3.1','fatma@gmail.com', '2024-06-10','adfsg'),
('Can', 'Balcý','cankuþbal6', 'can@gmail.com', '2024-07-01','iþlek67'),
('Deniz', 'Yalçýn', 'denizzzyalçýn66','deniz@gmail.com', '2024-08-12','lký56'),
('Ayþe', 'Derenoðlu','aysecýmderincim3', 'aysed@gmail.com', '2024-11-10','2356po'),
('Zeynep', 'Çobanoðlu', 'zeynobokurra','zeynepc@gmail.com', '2024-10-20','çlýku');

-- Kullanýcý-ayar
INSERT INTO kullanici_ayar (kullanici_id,gizlilik_ayari,bildirim_ayari) VALUES -- 0= hesabý gizli ve bildirime kapalý 1= hesabý açýk ve bildirim açýk
(1,1,1),
(2,0,1),
(3,1,0),
(4,0,0),
(5,1,1),
(6,0,1),
(7,1,0),
(8,1,1),
(9,0,0),
(10,1,0),
(11,0,1),
(12,0,0);

-- Gönderiler
INSERT INTO gonderi (kullanici_id, icerik,tarih) VALUES
(1, 'Merhaba dünya!','2024-01-01'),
(2, 'Bugün hava çok güzel.','2024-05-01'),
(1, 'Seviliyorsunuz beybilerrrr','2024-01-01'),
(2, 'Bu kadar aptal olma be kýzým.','2024-05-01'),
(3, 'SQL öðreniyorum!','2024-01-20'),
(4, 'Kahve içmeden asla.','2024-03-15'),
(5, 'Yazýlým güzeldir.','2024-07-01'),
(6, 'Kitap önerisi verir misiniz?','2024-11-10'),
(7, 'Yeni proje yayýnda.','2024-10-20'),
(8, 'Film önerisi olan var mý?','2024-02-10'),
(9, 'Pikniðe gideceðim.','2024-04-05'),
(10, 'Yeni blog yazýmý okudunuz mu?','2024-08-12');


-- Yorumlar
INSERT INTO yorum (gonderi_id, kullanici_id, yorum,tarih) VALUES
(1, 2, 'Hoþ geldin!','2024-02-01'),
(2, 3, 'Gerçekten öyle.','2024-04-12'),
(3, 4, 'Baþarýlar!','2024-03-15'),
(4, 5, 'Afiyet olsun.','2024-03-01'),
(5, 6, 'Katýlýyorum.','2024-04-25'),
(6, 7, 'Þunu okuyabilirsin...','2024-04-15'),
(7, 8, 'Tebrikler!','2024-04-10'),
(8, 9, 'Ýzle: Inception','2024-05-01'),
(9, 10, 'Keyifli olsun.','2024-04-20'),
(10, 1, 'Evet, çok güzel yazmýþsýn.','2024-04-01');

-- Beðeniler
INSERT INTO begeni (gonderi_id, kullanici_id,tarih) VALUES
(1, 2,'2024-01-01'),(1, 3,'2024-01-01'),(1, 5,'2024-01-01'),(1, 6,'2024-01-01'), (2, 3,'2024-11-10'),  
(2, 7,'2024-11-10'), (3, 4,'2024-10-20'), (4, 5,'2024-01-20'), (5, 6,'2024-04-01'),(2, 9,'2024-11-10'),
(6, 7,'2024-06-10'), (7, 8,'2024-05-01'), (8, 9,'2024-03-15'), (9, 10,'2024-08-12'), (10, 1,'2024-02-10'), 
(7, 1,'2024-05-01'), (7, 5,'2024-05-01'),(2, 4,'2024-11-10'),(7, 2,'2024-05-01'),(5,1,'2024-07-12'), 
(3, 5,'2024-10-20'), (3, 6,'2024-10-20');


-- Mesajlar
INSERT INTO mesaj (gonderen_id, alici_id, mesaj_metni,tarih) VALUES
(1, 2, 'Nasýlsýn?','2024-04-25'), 
(2, 1, 'Ýyiyim, sen?','2024-04-20'), 
(3, 4, 'Yarýn buluþalým mý?','2024-04-10'),
(4, 3, 'Olur!','2024-03-15'), 
(5, 6, 'Yeni dizi izledin mi?','2024-03-01'), 
(6, 5, 'Evet!','2024-05-01'),
(7, 8, 'Merhaba','2024-04-01'), 
(8, 7, 'Selam','2024-04-12'), 
(9, 10, 'Projeyi gönderdim.','2024-04-15'),
(10, 9, 'Kontrol ediyorum.','2024-02-01');

-- Etiketler
INSERT INTO etiket (ad) VALUES
('Yazýlým'), ('Film'), ('Kitap'), ('Müzik'), ('Hobi'),
('Doða'), ('Seyahat'), ('Yemek'), ('Kodlama'), ('Tasarým');

-- Gönderi-Etiket Baðlantýsý 
INSERT INTO gonderi_etiket (gonderi_id, etiket_id) VALUES
(1,1), (2,6), (3,9), (4,8), (5,1),
(6,3), (7,9), (8,2), (9,6), (10,10);

-------------------------------------------------------------------------------
-- Arkadaþlýklar (Arkadaþ Ekleme iþlemi)
INSERT INTO arkadaslik (gonderen_id, alan_id, durum, tarih) VALUES
(1, 2, 'kabul', '2024-02-01'),
(1, 3, 'beklemede', '2024-03-01'),
(2, 4, 'kabul', '2024-03-15'),
(3, 5, 'reddedildi', '2024-04-01'),
(4, 6, 'kabul', '2024-04-10'),
(5, 6, 'kabul', '2024-04-12'),
(6, 7, 'beklemede', '2024-04-15'),
(7, 8, 'kabul', '2024-04-20'),
(8, 9, 'kabul', '2024-04-25'),
(9, 10, 'kabul', '2024-05-01');
----------------------------------

-- Arkadaþ Silme(var olan kabul edilmiþ kiþiyi silme)
DELETE FROM arkadaslik
WHERE ((gonderen_id = 1 AND alan_id = 2)
OR (gonderen_id = 2 AND alan_id = 1))
AND durum = 'kabul';

---------------------------------------------------------------------------------

--------------------------------
--SQL SORGU ÝÞLEMÝ
--------------------------------

-- 1. WHERE ve LIKE: Ýsmi 'A' harfiyle baþlayan kullanýcýlar
SELECT * FROM kullanici WHERE ad LIKE 'A%';

-- 2. AND, OR: 2024'te kayýt olan ve adý A olan kullanýcý
SELECT * FROM kullanici WHERE kayit_tarihi BETWEEN '2024-01-01' AND '2024-05-31' AND ad LIKE 'A%';

-- 3. IN: Belirli kullanýcý ID'lerine sahip gönderiler
SELECT * FROM gonderi WHERE kullanici_id IN (1, 3, 5);

-- 4. INNER JOIN: Gönderilere yapýlan yorumlar (yorum içeriði + kullanýcý adý)
SELECT k.ad, y.yorum
FROM yorum y
INNER JOIN kullanici k ON y.kullanici_id = k.id;

-- 5. GROUP BY + COUNT: Her kullanýcýnýn yaptýðý yorum sayýsý
SELECT kullanici_id, COUNT(*) AS yorum_sayisi
FROM yorum
GROUP BY kullanici_id;

-- 6. HAVING:bir gönderiye 2 den fazla gelen beðeniler
SELECT gonderi_id, COUNT(*) AS begeni_sayisi
FROM begeni
GROUP BY gonderi_id
HAVING COUNT(*) > 2;


-- 7. ORDER BY + DESC: En yeni 5 gönderi
SELECT TOP 5 * FROM gonderi ORDER BY tarih DESC;

--8. CASE-WHEN: Arkadaþlýk durumu açýklamasý
SELECT gonderen_id, alan_id,
  CASE
    WHEN durum = 'kabul' THEN 'Arkadaþlar'
    WHEN durum = 'beklemede' THEN 'Bekleniyor'
    ELSE 'Reddedildi'
  END AS durum_aciklama
FROM arkadaslik;

-- 9. IS NULL: Yorumu olmayan gönderiler
SELECT g.id, g.icerik
FROM gonderi g
LEFT JOIN yorum y ON g.id = y.gonderi_id
WHERE y.id IS NULL;

--10. MIN: Arkadaþlýk iliþkilerinde en erken tarih (MIN) ve en geç (MAX)
SELECT MIN(tarih) AS ilk_arkadaslik, MAX(tarih) AS son_arkadaslik
FROM arkadaslik;

-- MÝN: Her kullanýcýnýn ilk gönderi tarihi
SELECT kullanici_id, MIN(tarih) AS ilk_gonderi_tarihi
FROM gonderi
GROUP BY kullanici_id;

--11. MAX: en çok beðeni alan gönderi
SELECT TOP 1 gonderi_id, COUNT(*) AS begeni_sayisi
FROM begeni
GROUP BY gonderi_id
ORDER BY begeni_sayisi DESC;
 -- en fazla yorum yapýlan gönderi
SELECT TOP 1 gonderi_id, COUNT(*) AS yorum_sayisi
FROM yorum
GROUP BY gonderi_id
ORDER BY yorum_sayisi DESC;

--DISTINCT : Yorum yapan tüm farklý kullanýcýlarý getir
SELECT DISTINCT kullanici_id
FROM yorum;
