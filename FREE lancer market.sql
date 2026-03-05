create database freelancerprodb;
use freelancerprodb;


create table users (user_id int primary key auto_increment,name varchar(100),email varchar(100) unique,role enum('client','freelancer','admin'),
created_at timestamp default current_timestamp);
create table profiles (profile_id int primary key auto_increment,user_id int,skills varchar(200),experience int,foreign key (user_id) references users(user_id));
create table categories (category_id int primary key auto_increment,category_name varchar(100));
create table projects (project_id int primary key auto_increment,client_id int,category_id int,title varchar(200),budget decimal(10,2),
status enum('open','in progress','completed') default 'open',foreign key (client_id) references users(user_id),foreign key (category_id) references categories(category_id));
create table projectskills (ps_id int primary key auto_increment,project_id int,skill_name varchar(100),foreign key (project_id) references projects(project_id));
create table bids (bid_id int primary key auto_increment,project_id int,freelancer_id int,bid_amount decimal(10,2),bid_date date,foreign key (project_id) references projects(project_id),
foreign key (freelancer_id) references users(user_id));
create table contracts (contract_id int primary key auto_increment,project_id int,freelancer_id int,start_date date,end_date date,foreign key (project_id) references projects(project_id),
foreign key (freelancer_id) references users(user_id));
create table payments (payment_id int primary key auto_increment,contract_id int,amount decimal(10,2),payment_date date,foreign key (contract_id) references contracts(contract_id));
create table reviews (review_id int primary key auto_increment,contract_id int,rating int check (rating between 1 and 5),comments varchar(255),foreign key (contract_id) references contracts(contract_id));
create table messages (message_id int primary key auto_increment,sender_id int,receiver_id int,message text,sent_at timestamp default current_timestamp,
foreign key (sender_id) references users(user_id),foreign key (receiver_id) references users(user_id));
create table notifications (notification_id int primary key auto_increment,user_id int,content varchar(255),status enum('read','unread') default 'unread',
foreign key (user_id) references users(user_id));
create table skills (skill_id int primary key auto_increment,skill_name varchar(100));
create table freelancerskills (fs_id int primary key auto_increment,freelancer_id int,skill_id int,foreign key (freelancer_id) references users(user_id),foreign key (skill_id) references skills(skill_id));
create table wallet (wallet_id int primary key auto_increment,user_id int,balance decimal(10,2),foreign key (user_id) references users(user_id));
create table transactions (transaction_id int primary key auto_increment,wallet_id int,amount decimal(10,2),type enum('credit','debit'),transaction_date date,
foreign key (wallet_id) references wallet(wallet_id));

insert into users (name,email,role) values ('user1','user1@gmail.com','client'),('user2','user2@gmail.com','client'),('user3','user3@gmail.com','client'),('user4','user4@gmail.com','client'),
('user5','user5@gmail.com','client'),('user6','user6@gmail.com','freelancer'),('user7','user7@gmail.com','freelancer'),('user8','user8@gmail.com','freelancer'),('user9','user9@gmail.com','freelancer'),
('user10','user10@gmail.com','freelancer'),('user11','user11@gmail.com','client'),('user12','user12@gmail.com','client'),('user13','user13@gmail.com','freelancer'),('user14','user14@gmail.com','freelancer'),
('user15','user15@gmail.com','client'),('user16','user16@gmail.com','freelancer'),('user17','user17@gmail.com','client'),('user18','user18@gmail.com','freelancer'),('user19','user19@gmail.com','client'),
('user20','user20@gmail.com','freelancer'),('user21','user21@gmail.com','client'),('user22','user22@gmail.com','freelancer'),('user23','user23@gmail.com','client'),('user24','user24@gmail.com','freelancer'),
('user25','user25@gmail.com','client'),('user26','user26@gmail.com','freelancer'),('user27','user27@gmail.com','client'),('user28','user28@gmail.com','freelancer'),('user29','user29@gmail.com','client'),
('user30','user30@gmail.com','freelancer'),('user31','user31@gmail.com','client'),('user32','user32@gmail.com','freelancer'),('user33','user33@gmail.com','client'),('user34','user34@gmail.com','freelancer'),
('user35','user35@gmail.com','client'),('user36','user36@gmail.com','freelancer'),('user37','user37@gmail.com','client'),('user38','user38@gmail.com','freelancer'),('user39','user39@gmail.com','client'),
('user40','user40@gmail.com','admin');

insert into categories (category_name) values ('web development'),('app development'),('graphic design'),('ui/ux design'),('content writing'),('seo'),('digital marketing'),('video editing'),('animation'),
('data entry'),('machine learning'),('ai development'),('cyber security'),('cloud computing'),('blockchain'),('game development'),('wordpress'),('shopify'),('laravel'),('react'),('angular'),('nodejs'),
('python'),('java'),('c++'),('mobile testing'),('software testing'),('technical writing'),('proof reading'),('translation'),('photography'),('illustration'),('voice over'),('social media'),('email marketing'),
('affiliate marketing'),('dropshipping'),('ecommerce'),('crm development'),('erp development');

insert into projects (client_id,category_id,title,budget,status) values (1,1,'project 1',10000,'open'),(2,2,'project 2',15000,'in progress'),(3,3,'project 3',20000,'completed'),(4,4,'project 4',12000,'open'),
(5,5,'project 5',18000,'open'),(6,6,'project 6',25000,'in progress'),(7,7,'project 7',30000,'completed'),(8,8,'project 8',22000,'open'),(9,9,'project 9',17000,'open'),(10,10,'project 10',26000,'in progress'),
(11,11,'project 11',28000,'completed'),(12,12,'project 12',9000,'open'),(13,13,'project 13',35000,'open'),(14,14,'project 14',40000,'in progress'),(15,15,'project 15',45000,'completed'),
(16,16,'project 16',11000,'open'),(17,17,'project 17',21000,'open'),(18,18,'project 18',31000,'in progress'),(19,19,'project 19',50000,'completed'),(20,20,'project 20',27000,'open'),(21,21,'project 21',15000,'open'),
(22,22,'project 22',16000,'in progress'),(23,23,'project 23',19000,'completed'),(24,24,'project 24',13000,'open'),(25,25,'project 25',24000,'open'),(26,26,'project 26',33000,'in progress'),
(27,27,'project 27',37000,'completed'),(28,28,'project 28',42000,'open'),(29,29,'project 29',14000,'open'),(30,30,'project 30',29000,'in progress'),(31,31,'project 31',32000,'completed'),
(32,32,'project 32',18000,'open'),(33,33,'project 33',21000,'open'),(34,34,'project 34',23000,'in progress'),(35,35,'project 35',26000,'completed'),(36,36,'project 36',30000,'open'),
(37,37,'project 37',34000,'open'),(38,38,'project 38',36000,'in progress'),(39,39,'project 39',41000,'completed'),(40,40,'project 40',45000,'open');

insert into projectskills (project_id,skill_name) values (1,'html'),(2,'css'),(3,'javascript'),(4,'python'),(5,'java'),(6,'react'),(7,'angular'),(8,'nodejs'),(9,'php'),(10,'laravel'),(11,'django'),
(12,'flutter'),(13,'kotlin'),(14,'swift'),(15,'sql'),(16,'mongodb'),(17,'firebase'),(18,'aws'),(19,'azure'),(20,'docker'),(21,'kubernetes'),(22,'wordpress'),(23,'shopify'),(24,'seo'),(25,'digital marketing'),
(26,'photoshop'),(27,'illustrator'),(28,'figma'),(29,'ui design'),(30,'ux research'),(31,'data analysis'),(32,'machine learning'),(33,'cyber security'),(34,'blockchain'),(35,'game dev'),(36,'testing'),
(37,'content writing'),(38,'translation'),(39,'video editing'),(40,'cloud computing');

insert into bids (project_id,freelancer_id,bid_amount,bid_date) values (1,6,9500,'2024-01-01'),
(2,7,14000,'2024-01-02'),
(3,8,19500,'2024-01-03'),
(4,9,11000,'2024-01-04'),
(5,10,17000,'2024-01-05'),
(6,11,24000,'2024-01-06'),
(7,12,28000,'2024-01-07'),
(8,13,21000,'2024-01-08'),
(9,14,16000,'2024-01-09'),
(10,15,25000,'2024-01-10'),
(11,16,27000,'2024-01-11'),
(12,17,8500,'2024-01-12'),
(13,18,33000,'2024-01-13'),
(14,19,38000,'2024-01-14'),
(15,20,42000,'2024-01-15'),
(16,21,10500,'2024-01-16'),
(17,22,20000,'2024-01-17'),
(18,23,30000,'2024-01-18'),
(19,24,48000,'2024-01-19'),
(20,25,26000,'2024-01-20'),
(21,26,14000,'2024-01-21'),
(22,27,15000,'2024-01-22'),
(23,28,17500,'2024-01-23'),
(24,29,12000,'2024-01-24'),
(25,30,23000,'2024-01-25'),
(26,31,31000,'2024-01-26'),
(27,32,35000,'2024-01-27'),
(28,33,40000,'2024-01-28'),
(29,34,13000,'2024-01-29'),
(30,35,27000,'2024-01-30'),
(31,36,30000,'2024-02-01'),
(32,37,16000,'2024-02-02'),
(33,38,19000,'2024-02-03'),
(34,39,21000,'2024-02-04'),
(35,40,25000,'2024-02-05'),
(36,6,29000,'2024-02-06'),
(37,7,33000,'2024-02-07'),
(38,8,35000,'2024-02-08'),
(39,9,39000,'2024-02-09'),
(40,10,42000,'2024-02-10');

insert into contracts (project_id,freelancer_id,start_date,end_date) values(1,6,'2024-01-01','2024-01-10'),
(2,7,'2024-01-02','2024-01-12'),
(3,8,'2024-01-03','2024-01-15'),
(4,9,'2024-01-04','2024-01-14'),
(5,10,'2024-01-05','2024-01-18'),
(6,11,'2024-01-06','2024-01-20'),
(7,12,'2024-01-07','2024-01-22'),
(8,13,'2024-01-08','2024-01-25'),
(9,14,'2024-01-09','2024-01-28'),
(10,15,'2024-01-10','2024-01-30'),
(11,16,'2024-02-01','2024-02-10'),
(12,17,'2024-02-02','2024-02-12'),
(13,18,'2024-02-03','2024-02-15'),
(14,19,'2024-02-04','2024-02-18'),
(15,20,'2024-02-05','2024-02-20'),
(16,21,'2024-02-06','2024-02-22'),
(17,22,'2024-02-07','2024-02-25'),
(18,23,'2024-02-08','2024-02-28'),
(19,24,'2024-02-09','2024-03-01'),
(20,25,'2024-02-10','2024-03-03'),
(21,26,'2024-03-01','2024-03-10'),
(22,27,'2024-03-02','2024-03-12'),
(23,28,'2024-03-03','2024-03-15'),
(24,29,'2024-03-04','2024-03-18'),
(25,30,'2024-03-05','2024-03-20'),
(26,31,'2024-03-06','2024-03-22'),
(27,32,'2024-03-07','2024-03-25'),
(28,33,'2024-03-08','2024-03-28'),
(29,34,'2024-03-09','2024-03-30'),
(30,35,'2024-03-10','2024-04-02'),
(31,36,'2024-04-01','2024-04-10'),
(32,37,'2024-04-02','2024-04-12'),
(33,38,'2024-04-03','2024-04-15'),
(34,39,'2024-04-04','2024-04-18'),
(35,40,'2024-04-05','2024-04-20'),
(36,6,'2024-04-06','2024-04-22'),
(37,7,'2024-04-07','2024-04-25'),
(38,8,'2024-04-08','2024-04-28'),
(39,9,'2024-04-09','2024-04-30'),
(40,10,'2024-04-10','2024-05-02');

insert into payments (contract_id,amount,payment_date) values (1,10000,'2024-01-11'),
(2,15000,'2024-01-13'),
(3,20000,'2024-01-16'),
(4,12000,'2024-01-15'),
(5,18000,'2024-01-19'),
(6,25000,'2024-01-21'),
(7,30000,'2024-01-23'),
(8,22000,'2024-01-26'),
(9,17000,'2024-01-29'),
(10,26000,'2024-01-31'),
(11,28000,'2024-02-11'),
(12,9000,'2024-02-13'),
(13,35000,'2024-02-16'),
(14,40000,'2024-02-19'),
(15,45000,'2024-02-21'),
(16,11000,'2024-02-23'),
(17,21000,'2024-02-26'),
(18,31000,'2024-02-29'),
(19,50000,'2024-03-02'),
(20,27000,'2024-03-04'),
(21,15000,'2024-03-11'),
(22,16000,'2024-03-13'),
(23,19000,'2024-03-16'),
(24,13000,'2024-03-19'),
(25,24000,'2024-03-21'),
(26,33000,'2024-03-23'),
(27,37000,'2024-03-26'),
(28,42000,'2024-03-29'),
(29,14000,'2024-03-31'),
(30,29000,'2024-04-03'),
(31,32000,'2024-04-11'),
(32,18000,'2024-04-13'),
(33,21000,'2024-04-16'),
(34,23000,'2024-04-19'),
(35,26000,'2024-04-21'),
(36,30000,'2024-04-23'),
(37,34000,'2024-04-26'),
(38,36000,'2024-04-29'),
(39,41000,'2024-05-01'),
(40,45000,'2024-05-03');

insert into reviews (contract_id,rating,comments) values (1,5,'excellent work'),
(2,4,'very good'),
(3,5,'outstanding'),
(4,3,'average'),
(5,4,'nice work'),
(6,5,'perfect'),
(7,4,'good communication'),
(8,5,'highly recommended'),
(9,3,'satisfactory'),
(10,4,'well done'),
(11,5,'superb'),
(12,4,'good effort'),
(13,5,'amazing'),
(14,3,'can improve'),
(15,4,'good delivery'),
(16,5,'excellent timing'),
(17,4,'professional'),
(18,5,'top quality'),
(19,5,'fantastic'),
(20,4,'great'),
(21,3,'okay'),
(22,4,'nice'),
(23,5,'brilliant'),
(24,4,'good'),
(25,5,'excellent'),
(26,4,'very professional'),
(27,5,'outstanding work'),
(28,4,'impressive'),
(29,3,'average job'),
(30,4,'nice output'),
(31,5,'highly skilled'),
(32,4,'good job'),
(33,5,'excellent service'),
(34,4,'well managed'),
(35,5,'top performer'),
(36,4,'very good work'),
(37,5,'perfect delivery'),
(38,4,'nice execution'),
(39,5,'brilliant work'),
(40,4,'great experience');

insert into messages (sender_id,receiver_id,message) values (1,6,'project discussion 1'),
(2,7,'project discussion 2'),
(3,8,'project discussion 3'),
(4,9,'project discussion 4'),
(5,10,'project discussion 5'),
(6,1,'reply 1'),
(7,2,'reply 2'),
(8,3,'reply 3'),
(9,4,'reply 4'),
(10,5,'reply 5'),
(11,16,'hello'),
(12,17,'hi'),
(13,18,'details sent'),
(14,19,'please check'),
(15,20,'updated'),
(16,11,'received'),
(17,12,'confirmed'),
(18,13,'review please'),
(19,14,'thanks'),
(20,15,'approved'),
(21,26,'message 21'),
(22,27,'message 22'),
(23,28,'message 23'),
(24,29,'message 24'),
(25,30,'message 25'),
(26,21,'reply 21'),
(27,22,'reply 22'),
(28,23,'reply 23'),
(29,24,'reply 24'),
(30,25,'reply 25'),
(31,36,'message 31'),
(32,37,'message 32'),
(33,38,'message 33'),
(34,39,'message 34'),
(35,40,'message 35'),
(36,31,'reply 31'),
(37,32,'reply 32'),
(38,33,'reply 33'),
(39,34,'reply 34'),
(40,35,'reply 35');

insert into notifications (user_id, content, status) values
(1,'new bid received','unread'),
(2,'project approved','read'),
(3,'payment credited','unread'),
(4,'new message arrived','unread'),
(5,'contract started','read'),
(6,'review received','unread'),
(7,'wallet updated','read'),
(8,'project completed','unread'),
(9,'bid rejected','read'),
(10,'new freelancer applied','unread'),
(11,'milestone released','read'),
(12,'profile viewed','unread'),
(13,'new project posted','unread'),
(14,'payment pending','read'),
(15,'contract ended','unread'),
(16,'bid accepted','read'),
(17,'new notification','unread'),
(18,'security alert','read'),
(19,'password changed','unread'),
(20,'withdrawal processed','read'),
(21,'bonus credited','unread'),
(22,'offer expired','read'),
(23,'project reopened','unread'),
(24,'feedback received','read'),
(25,'new skill added','unread'),
(26,'system update','read'),
(27,'verification complete','unread'),
(28,'new contract','read'),
(29,'reminder sent','unread'),
(30,'bid withdrawn','read'),
(31,'invoice generated','unread'),
(32,'invoice paid','read'),
(33,'message read','unread'),
(34,'new update available','read'),
(35,'subscription renewed','unread'),
(36,'payment failed','read'),
(37,'escrow funded','unread'),
(38,'escrow released','read'),
(39,'new milestone added','unread'),
(40,'system maintenance','read');

insert into skills (skill_name) values
('html'),('css'),('javascript'),('react'),('angular'),
('nodejs'),('python'),('java'),('c++'),('php'),
('laravel'),('django'),('mysql'),('mongodb'),('ui design'),
('ux research'),('seo'),('content writing'),('video editing'),('photoshop'),
('illustrator'),('machine learning'),('ai'),('cloud aws'),('azure'),
('docker'),('kubernetes'),('blockchain'),('wordpress'),('shopify'),
('flutter'),('swift'),('kotlin'),('testing'),('cyber security'),
('data analysis'),('power bi'),('excel'),('crm'),('erp');


insert into freelancerskills (freelancer_id, skill_id) values
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10),
(11,11),(12,12),(13,13),(14,14),(15,15),
(16,16),(17,17),(18,18),(19,19),(20,20),
(21,21),(22,22),(23,23),(24,24),(25,25),
(26,26),(27,27),(28,28),(29,29),(30,30),
(31,31),(32,32),(33,33),(34,34),(35,35),
(36,36),(37,37),(38,38),(39,39),(40,40);

insert into wallet (user_id, balance) values
(1,5000),(2,4500),(3,3000),(4,7000),(5,6500),
(6,2000),(7,9000),(8,1000),(9,8500),(10,4000),
(11,5500),(12,6000),(13,2500),(14,7200),(15,8100),
(16,3300),(17,4700),(18,9200),(19,1500),(20,3900),
(21,8800),(22,1200),(23,5100),(24,6400),(25,7300),
(26,2600),(27,9800),(28,1400),(29,3600),(30,7700),
(31,4300),(32,5800),(33,6900),(34,2100),(35,9900),
(36,3100),(37,8400),(38,2700),(39,4600),(40,5200);

insert into transactions (wallet_id, amount, type, transaction_date) values
(1,1000,'credit','2026-01-01'),
(2,500,'debit','2026-01-02'),
(3,700,'credit','2026-01-03'),
(4,300,'debit','2026-01-04'),
(5,900,'credit','2026-01-05'),
(6,400,'debit','2026-01-06'),
(7,1200,'credit','2026-01-07'),
(8,200,'debit','2026-01-08'),
(9,1500,'credit','2026-01-09'),
(10,600,'debit','2026-01-10'),
(11,800,'credit','2026-01-11'),
(12,350,'debit','2026-01-12'),
(13,950,'credit','2026-01-13'),
(14,500,'debit','2026-01-14'),
(15,1100,'credit','2026-01-15'),
(16,250,'debit','2026-01-16'),
(17,1300,'credit','2026-01-17'),
(18,450,'debit','2026-01-18'),
(19,1400,'credit','2026-01-19'),
(20,550,'debit','2026-01-20'),
(21,1600,'credit','2026-01-21'),
(22,300,'debit','2026-01-22'),
(23,1700,'credit','2026-01-23'),
(24,650,'debit','2026-01-24'),
(25,1800,'credit','2026-01-25'),
(26,700,'debit','2026-01-26'),
(27,1900,'credit','2026-01-27'),
(28,750,'debit','2026-01-28'),
(29,2000,'credit','2026-01-29'),
(30,800,'debit','2026-01-30'),
(31,2100,'credit','2026-01-31'),
(32,850,'debit','2026-02-01'),
(33,2200,'credit','2026-02-02'),
(34,900,'debit','2026-02-03'),
(35,2300,'credit','2026-02-04'),
(36,950,'debit','2026-02-05'),
(37,2400,'credit','2026-02-06'),
(38,1000,'debit','2026-02-07'),
(39,2500,'credit','2026-02-08'),
(40,1100,'debit','2026-02-09');

select * from users
select * from categories
select * from projects
select * from projectskills

# view all users
select * from users;

# view all freelancers
select * from users where role = 'freelancer';

# view all clients
select * from users where role = 'client';

# list all projects with client name
select p.project_id, p.title, p.budget, p.status, u.name as client_name from projects p join users u on p.client_id = u.user_id;

# total number of projects
select count(*) as total_projects from projects;

# highest budget project
select * from projects order by budget desc limit 1;

# total bids per project
select project_id, count(*) as total_bids from bids group by project_id;

# average bid amount
select avg(bid_amount) as avg_bid from bids;

# freelancer total earnings
select u.name, sum(pay.amount) as total_earnings from payments pay join contracts c on pay.contract_id = c.contract_id join users u on c.freelancer_id = u.user_id group by u.name;

# top 5 freelancers by earnings
select u.name, sum(pay.amount) as earnings from payments pay join contracts c on pay.contract_id = c.contract_id join users u on c.freelancer_id = u.user_id group by u.name
order by earnings desc limit 5;

# projects with more than 3 bids
select project_id from bids group by project_id having count(*) > 3;

# completed projects
select * from projects where status = 'completed';

# wallet balance greater than 5000
select * from wallet where balance > 5000;

# total transaction amount per wallet
select wallet_id, sum(amount) as total_amount from transactions group by wallet_id;

# inner join example
select c.contract_id, p.title, u.name from contracts c join projects p on c.project_id = p.project_id join users u on c.freelancer_id = u.user_id;

# left join example
select u.name, w.balance from users u left join wallet w on u.user_id = w.user_id;

# subquery – projects above average budget
select * from projects where budget > (select avg(budget) from projects);

#  view creation
create view project_summary as select p.project_id, p.title, u.name as client_name from projects p join users u on p.client_id = u.user_id;

# use view
select * from project_summary;

# window function – rank freelancers by earnings
select u.name, sum(pay.amount) as earnings,rank() over (order by sum(pay.amount) desc) as ranking from payments pay join contracts c on pay.contract_id = c.contract_id
join users u on c.freelancer_id = u.user_id group by u.name;

# stored procedure
delimiter //
create procedure getfreelancerearnings(in fid int)
begin
   select u.name, sum(pay.amount) as earnings
   from payments pay
   join contracts c on pay.contract_id = c.contract_id
   join users u on c.freelancer_id = u.user_id
   where u.user_id = fid
   group by u.name;
end //
delimiter ;

# call procedure
call getfreelancerearnings(1);

# trigger – auto update wallet after payment
delimiter //
create trigger update_wallet_after_payment
after insert on payments
for each row
begin
   update wallet
   set balance = balance + new.amount
   where user_id = (
       select freelancer_id
       from contracts
       where contract_id = new.contract_id
   );
end //
delimiter ;

# total payments per project
select p.project_id, p.title, sum(pay.amount) as total_payment
from payments pay
join contracts c on pay.contract_id = c.contract_id
join projects p on c.project_id = p.project_id
group by p.project_id, p.title;

# freelancer with highest average rating
select u.name, avg(r.rating) as avg_rating
from reviews r
join contracts c on r.contract_id = c.contract_id
join users u on c.freelancer_id = u.user_id
group by u.name
order by avg_rating desc
limit 1;

# total projects per category
select cat.category_name, count(p.project_id) as total_projects
from projects p
join categories cat on p.category_id = cat.category_id
group by cat.category_name;

# freelancers who placed more than 5 bids
select freelancer_id, count(*) as total_bids
from bids
group by freelancer_id
having count(*) > 5;

# latest 5 transactions
select * from transactions
order by transaction_date desc
limit 5;

# projects without any bids
select p.project_id, p.title
from projects p
left join bids b on p.project_id = b.project_id
where b.bid_id is null;

# total unread notifications per user
select user_id, count(*) as unread_count
from notifications
where status = 'unread'
group by user_id;

# freelancer skill count
select freelancer_id, count(skill_id) as total_skills
from freelancerskills
group by freelancer_id;

# users who have wallet but no transactions
select w.user_id
from wallet w
left join transactions t on w.wallet_id = t.wallet_id
where t.transaction_id is null;

# monthly total transaction summary
select month(transaction_date) as month,
       sum(amount) as total_amount
from transactions
group by month(transaction_date)
order by month;

# Projects with budget greater than average budget
SELECT * FROM Projects WHERE budget > ( SELECT AVG(budget) FROM Projects);

# Freelancer who earned the highest total payment
SELECT name FROM Users WHERE user_id = ( SELECT c.freelancer_id FROM Contracts c JOIN Payments p ON c.contract_id = p.contract_id GROUP BY c.freelancer_id ORDER BY SUM(p.amount) DESC LIMIT 1 );

# all tables in one big join query
select u.user_id,u.name as user_name,u.role,p.project_id,p.title as project_title,p.budget,p.status as project_status,cat.category_name,b.bid_id,b.bid_amount,
c.contract_id,c.start_date,c.end_date,pay.payment_id,pay.amount as payment_amount,r.review_id,r.rating,m.message_id,m.message,n.notification_id,n.content as notification_content,
s.skill_name,w.wallet_id,w.balance,t.transaction_id,t.amount as transaction_amount,t.type as transaction_type
from users u 
left join projects p 
    on u.user_id = p.client_id
left join categories cat 
    on p.category_id = cat.category_id
left join bids b 
    on p.project_id = b.project_id
left join contracts c 
    on p.project_id = c.project_id
left join payments pay 
    on c.contract_id = pay.contract_id
left join reviews r 
    on c.contract_id = r.contract_id
left join messages m 
    on u.user_id = m.sender_id
left join notifications n 
    on u.user_id = n.user_id
left join freelancerskills fs 
    on u.user_id = fs.freelancer_id
left join skills s 
    on fs.skill_id = s.skill_id
left join wallet w 
    on u.user_id = w.user_id
left join transactions t 
    on w.wallet_id = t.wallet_id;


