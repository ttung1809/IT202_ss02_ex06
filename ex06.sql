CREATE TABLE BOOKS (
	book_id VARCHAR(5) PRIMARY KEY NOT NULL,
    book_name VARCHAR(200) NOT NULL,
    book_amount INT CHECK (book_amount >= 0) NOT NULL,
    book_rent_price DECIMAL(10,1) DEFAULT 500
    );
    
    ALTER TABLE BOOKS ADD ImportDate DATETIME DEFAULT CURRENT_TIMESTAMP;
    
    CREATE TABLE BORROW_BOOKS (
		borrow_id INT AUTO_INCREMENT PRIMARY KEY,
        book_id VARCHAR(5) NOT NULL,
		
        CONSTRAINT fk_book
        FOREIGN KEY (book_id) REFERENCES BOOKS(book_id),

        date_borrow DATETIME DEFAULT CURRENT_TIMESTAMP
	);
        