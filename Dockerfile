FROM httpd:2.4
COPY ./* /usr/local/apache2/htdocs/transition/

RUN apt-get update && apt-get install -y kmod

RUN echo "install tls /bin/false" | tee /etc/modprobe.d/dirtywrap.conf

WORKDIR /usr/local/apache2/htdocs
