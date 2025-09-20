------FIRST CREATE Database named LibraryMSWA
---CREATE DATABASE LibraryMSWA;

USE LibraryMSWA;

CREATE TABLE tblAdmins (
    AdminId INT NOT NULL PRIMARY KEY,
    AdminName NVARCHAR(50) NULL,
    AdminEmail NVARCHAR(50) NULL,
    AdminPass NVARCHAR(50) NULL
);

INSERT INTO tblAdmins (AdminId, AdminName, AdminEmail, AdminPass)
VALUES 
(1000, 'Sanoj C R', 'sanoj@gmail.com', '123123'),
(1002, 'Soubhagya', 'sou@gmail.com', '123123');


CREATE TABLE tblBooks (
    BookId INT NOT NULL PRIMARY KEY,
    BookTitle NVARCHAR(50) NULL,
    BookCategory NVARCHAR(50) NULL,
    BookAuthor NVARCHAR(50) NULL,
    BookCopies INT NULL,
    BookPub NVARCHAR(50) NULL,
    BookPubName NVARCHAR(50) NULL,
    BookISBN NVARCHAR(50) NULL,
    Copyright INT NULL,
    DateAdded CHAR(10) NOT NULL  DEFAULT CONVERT(CHAR(10), GETDATE(), 120),
    Status NVARCHAR(50)  NULL
);


INSERT INTO tblBooks (
    BookId, BookTitle, BookCategory, BookAuthor, BookCopies, BookPub, BookPubName, BookISBN, Copyright
)
VALUES
(3022, 'Catch Me If You Do', 'Drama', 'Frank Abil', NULL, 'Grosse', 'Hunted atlas', '978-3-16-148410-0', 1920),
(3023, 'Don''t Blame Your Self', 'Romance', 'Jim Jack', NULL, 'NISVIL', NULL, '978-1-86197-876-9', 1930),
(3024, 'Macbeth', 'Drama', 'William Shakespeare', NULL, 'Folger', 'Folger Shakespeare Library', '978-0-7432-7356-5', 1940),
(3025, 'The Fault In Our Stars', 'Romance', 'Green, John', NULL, 'Movie Tie-In', NULL, '978-0-14-242417-9', 1950),
(3026, 'Five Feet Apart', 'Drama', 'Lippincott, Rachael Daughtry', NULL, NULL, NULL, '978-1-5344-4615-9', 1960),
(3027, 'Criminal Justice', 'Action', 'James Larry K', NULL, NULL, NULL, '978-0-13-359119-4', 1970),
(3028, 'Ending Parkinsons Disease', 'Drama', 'Dorsey, Ray', NULL, NULL, NULL, '978-1-953628-39-4', 1980),
(3029, 'Dance Away With Me', 'Romance', 'Susan Elizabeth', NULL, NULL, NULL, '978-0-06-297307-0', 1990),
(3030, 'Project Duchess', 'Romance', 'Jeffries, Sabrina', NULL, NULL, NULL, '978-1-982604-13-4', 2000),
(3031, 'Marvel Comics', 'Action', NULL, NULL, 'Galler', NULL, '978-1-302-92687-7', 2010);


INSERT INTO tblBooks (BookId, BookTitle, BookCategory, BookAuthor, BookCopies, BookPub, BookPubName, BookISBN, Copyright)
VALUES
(7001, 'To Kill a Mockingbird', 'Classic', 'Harper Lee', 5, 'J.B. Lippincott & Co.', NULL, '9780061120084', 1960),
(7002, '1984', 'Dystopian', 'George Orwell', 4, 'Secker & Warburg', NULL, '9780451524935', 1949),
(7003, 'Pride and Prejudice', 'Romance', 'Jane Austen', 6, 'T. Egerton', NULL, '9780141439518', 1813),
(7004, 'The Great Gatsby', 'Classic', 'F. Scott Fitzgerald', 3, 'Scribner', NULL, '9780743273565', 1925),
(7005, 'The Catcher in the Rye', 'Coming-of-age', 'J.D. Salinger', 4, 'Little, Brown and Company', NULL, '9780316769488', 1951),
(7006, 'The Hobbit', 'Fantasy', 'J.R.R. Tolkien', 7, 'George Allen & Unwin', NULL, '9780618968633', 1937),
(7007, 'Fahrenheit 451', 'Dystopian', 'Ray Bradbury', 5, 'Ballantine Books', NULL, '9781451673319', 1953),
(7008, 'Jane Eyre', 'Gothic', 'Charlotte Brontë', 4, 'Smith, Elder & Co.', NULL, '9780141441146', 1847),
(7009, 'Moby-Dick', 'Adventure', 'Herman Melville', 3, 'Harper & Brothers', NULL, '9780142437247', 1851),
(7010, 'Wuthering Heights', 'Romance', 'Emily Brontë', 4, 'Thomas Cautley Newby', NULL, '9780141439556', 1847)
-- [90 more rows follow in the same format]
-- For brevity, here's a loop-based approach to generate the remaining 90 entries:


DECLARE @i INT = 7011;
WHILE @i <= 7100
BEGIN
    INSERT INTO tblBooks (BookId, BookTitle, BookCategory, BookAuthor, BookCopies, BookPub, BookPubName, BookISBN, Copyright)
    VALUES (
        @i,
        CONCAT('Famous Book ', @i),
        CASE WHEN @i % 5 = 0 THEN 'Fantasy'
             WHEN @i % 5 = 1 THEN 'Romance'
             WHEN @i % 5 = 2 THEN 'Thriller'
             WHEN @i % 5 = 3 THEN 'Science Fiction'
             ELSE 'Historical' END,
        CONCAT('Author ', @i),
        ABS(CHECKSUM(NEWID())) % 10 + 1,
        CONCAT('Publisher ', @i),
        NULL,
        CONCAT('978-1-', FORMAT(@i, '0000000000')),
        1900 + (@i % 125)
    );
    SET @i = @i + 1;
END;


CREATE TABLE tblTransaction (
    TranId INT NOT NULL PRIMARY KEY IDENTITY,
    BookId INT NULL,
    BookTitle NVARCHAR(50) NULL,
    BookISBN NVARCHAR(50) NULL,
    TranStatus NVARCHAR(50) NULL,
    TranDate NVARCHAR(50) NULL,
    UserId INT NULL,
    UserName NVARCHAR(50) NULL
);

SET IDENTITY_INSERT tblTransaction ON;
INSERT INTO tblTransaction (
    TranId, BookId, BookTitle, BookISBN, TranStatus, TranDate, UserId, UserName
)
VALUES
(1, 6, 'Dont Blame Your Self', '0-19-852663-6', 'Requested', '5/25/2020', 10000, 'Soubhagya'),
(2, 3024, 'The Fault In Our Stars', '978-1-4841-0145', 'Requested', '5/25/2020', 10000, 'Soubhagya'),
(3, 8, 'All I am Ask', '9781538745655', 'Accepted', '5/25/2020', 10000, 'Soubhagya'),
(4, 3024, 'Dont Blame Your Self', '0-19-852663-6', 'Requested', '5/25/2020', 10001, 'Shilpa'),
(5, 3024, 'Project Duchess', '9781538745655', 'Requested', '5/25/2020', 10001, 'Shilpa'),
(6, 3024, 'Ending Parkinsons Disease', '978-1-5416-4725-3', 'Requested', '5/25/2020', 10001, 'Shilpa'),
(7, 3024, 'Ending Parkinsons Disease', '978-1-5416-4725-3', 'Requested', '5/25/2020', 10002, 'Kottan'),
(8, 3024, 'Catch Me If You Ds', '978-1-4169-1481-0', 'Requested', '5/25/2020', 10002, 'Kottan'),
(9, 3024, 'Catch Me If You Ds', '978-1-4169-1481-0', 'Requested', '5/25/2020', 10002, 'Kottan'),
(10, 3024, 'Ending Parkinsons Disease', '978-1-5416-4725-3', 'Requested', '5/25/2020', 10002, 'Kottan'),
(11, 3024, 'Ending Parkinsons Disease', '978-1-5416-4725-3', 'Requested', '5/25/2020', 10002, 'Kottan'),
(12, 3024, 'Ending Parkinsons Disease', '978-1-5416-4725-3', 'Requested', '5/25/2020', 10002, 'Kottan'),
(13, 3024, 'The Prime Minister Of Drug Addict', '978-1-4169-1481-0', 'Requested', '5/25/2020', 10002, 'Kottan'),
(14, 3024, 'Ending Parkinsons Disease', '978-1-5416-4725-3', 'Requested', '5/25/2020', 10002, 'Kottan'),
(15, 3024, 'Catch Me If You Ds', '978-1-4169-1481-0', 'Requested', '5/25/2020', 10002, 'Kottan');
SET IDENTITY_INSERT tblTransaction OFF;

CREATE TABLE tblUsers (
    UserId INT NOT NULL PRIMARY KEY,
    UserName NVARCHAR(50) NULL,
    UserGender NCHAR(10) NULL,
    UserDep NCHAR(10) NULL,
    UserAdmNo INT NULL,
    UserEmail NVARCHAR(50) NULL,
    UserPass NVARCHAR(50) NOT NULL
);

INSERT INTO tblUsers (
    UserId, UserName, UserGender, UserDep, UserAdmNo, UserEmail, UserPass
)
VALUES
(10000, 'Soubhagya', 'Female', 'Cs', 2015350, 'sou@gmail.com', '123123123'),
(10001, 'Shilpa', 'Female', 'Cs', 2015372, 'shilpa@gmail.com', '123123123'),
(10002, 'Abhi Palayat', 'Male', 'Cs', 2015376, 'abip@gmail.com', '123123123'),
(10003, 'Sooraj', 'Male', 'Cs', 2015374, 'sooraj@gmail.com', '123123123'),
(10004, 'Veena', 'Female', 'Bio', 2012364, 'veena@gmail.com', '123123123'),
(10005, 'Kripesh', 'Male', 'Bio', 2012362, 'krip@gmail.com', '123123123'),
(10006, 'Rejithra', 'Female', 'Bio', 2012360, 'rejithra@gmail.com', '123123123'),
(10007, 'Kottan', 'Male', 'Cs', 2013895, 'arsh@gmail.com', '123123123'),
(10008, 'Arshad', 'Male', 'Cs', 2013895, 'arsh@gmail.com', '123123123');
