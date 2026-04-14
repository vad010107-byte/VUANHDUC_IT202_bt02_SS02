
ALTER TABLE customers
MODIFY email VARCHAR(100) NOT NULL;
ALTER TABLE customers
ADD CONSTRAINT unique_email UNIQUE (email);
ALTER TABLE customers
ADD CONSTRAINT check_age CHECK (age >= 0);
INSERT INTO customers (email, age) VALUES (NULL, 10);
INSERT INTO customers (email, age) VALUES ('test@gmail.com', -5);
INSERT INTO customers (email, age) VALUES ('ok@gmail.com', 20);