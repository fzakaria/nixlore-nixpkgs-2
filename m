From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ebook2cw: fix darwin build
Date: Thu, 13 May 2021 07:46:29 +0000
Message-ID: <122801.patch.c1fdc003fc07@nixpkgs.nixlore.dev>
In-Reply-To: <122801@nixpkgs.nixlore.dev>
References: <122801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122801/commits/c1fdc003fc0767351f23d9505692b143a79d13c9
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radio/ebook2cw/Makefile.patch             | 25 +++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/ebook2cw/Makefile.patch b/pkgs/applications/radio/ebook2cw/Makefile.patch
index be6c32e41470..17b9a782e1eb 100644
--- a/pkgs/applications/radio/ebook2cw/Makefile.patch
+++ b/pkgs/applications/radio/ebook2cw/Makefile.patch
@@ -1,8 +1,29 @@
 diff --git a/Makefile b/Makefile
-index 005d60d..f69c7fe 100644
+index 005d60d..0718f7e 100644
 --- a/Makefile
 +++ b/Makefile
-@@ -41,6 +41,7 @@ install:
+@@ -24,23 +24,24 @@ endif
+ all: ebook2cw
+ 
+ ebook2cw: ebook2cw.c codetables.h
+-	gcc ebook2cw.c -pedantic -Wall -lm $(LDFLAGS) $(CFLAGS) -o ebook2cw
++	$(CC) ebook2cw.c -pedantic -Wall -lm $(LDFLAGS) $(CFLAGS) -o ebook2cw
+ 	msgfmt -o po/de.mo po/de.po
+ 
+ cgi: ebook2cw.c codetables.h
+-	gcc -static ebook2cw.c $(LDFLAGS) -lm $(CFLAGS) -D CGI -o cw.cgi
++	$(CC) -static ebook2cw.c $(LDFLAGS) -lm $(CFLAGS) -D CGI -o cw.cgi
+ 
+ cgibuffered: ebook2cw.c codetables.h
+-	gcc -static ebook2cw.c $(LDFLAGS) -lm $(CFLAGS) -D CGI -D CGIBUFFERED -o cw.cgi
++	$(CC) -static ebook2cw.c $(LDFLAGS) -lm $(CFLAGS) -D CGI -D CGIBUFFERED -o cw.cgi
+ 
+ static:
+-	gcc -static ebook2cw.c $(LDFLAGS) -lm $(CFLAGS) -o ebook2cw
++	$(CC) -static ebook2cw.c $(LDFLAGS) -lm $(CFLAGS) -o ebook2cw
+ 
+ install:
+ 	install -d -v                      $(DESTDIR)/share/man/man1/
  	install -d -v                      $(DESTDIR)/bin/
  	install -d -v                      $(DESTDIR)/share/doc/ebook2cw/
  	install -d -v                      $(DESTDIR)/share/doc/ebook2cw/examples/
