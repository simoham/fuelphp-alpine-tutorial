FROM alpine:3.23.3

WORKDIR /app

RUN  apk add php-apache2 php-bcmath php-bz2 php-calendar php-cgi php-common php-ctype \
     php-curl php-dba php-dom php-embed php-enchant php-exif  \
     php-ffi php-fileinfo php-fpm php-ftp php-gd php-gettext php-gmp php-iconv php-intl  \
     php-ldap  php-mbstring php-mysqli php-mysqlnd php-odbc php-opcache php-openssl \
     php-pcntl php-pdo php-pdo_dblib php-pdo_mysql php-pdo_odbc php-pdo_pgsql php-pdo_sqlite php-pear \
     php-pgsql php-phar php-phpdbg php-posix php-session php-shmop php-simplexml php-snmp php-soap php-sockets \
     php-sodium php-sqlite3 php-sysvmsg php-sysvsem php-sysvshm php-tidy php-tokenizer php-xml \
     php-xmlreader php-xmlwriter php-xsl php-zip

RUN apk add wget bash lsof htop

RUN wget https://getcomposer.org/download/2.9.5/composer.phar && mv composer.phar /usr/sbin && chmod a+x /usr/sbin/composer.phar

COPY . .
RUN rm -rf composer.lock
RUN composer.phar update

EXPOSE 8000

CMD ["php", "oil", "server", "--host=0.0.0.0"]
