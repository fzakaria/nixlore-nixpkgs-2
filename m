From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpExtensions.phar: Not supported gzip compression and OpenSSL signatures
Date: Thu, 03 Dec 2020 16:09:53 +0000
Message-ID: <89442.c738108145@nixpkgs.nixlore.dev>
In-Reply-To: <89442@nixpkgs.nixlore.dev>
References: <89442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89442#issuecomment-738108145
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working with this change:
```
diff --git a/pkgs/development/interpreters/php/7.4.nix b/pkgs/development/interpreters/php/7.4.nix
index b45da1fb86c..830f12deabf 100644
--- a/pkgs/development/interpreters/php/7.4.nix
+++ b/pkgs/development/interpreters/php/7.4.nix
@@ -9,7 +9,7 @@ let
   });

 in base.withExtensions ({ all, ... }: with all; ([
-  bcmath calendar curl ctype dom exif fileinfo filter ftp gd
+  bcmath bz2 calendar curl ctype dom exif fileinfo filter ftp gd
   gettext gmp iconv intl json ldap mbstring mysqli mysqlnd opcache
   openssl pcntl pdo pdo_mysql pdo_odbc pdo_pgsql pdo_sqlite pgsql
   posix readline session simplexml sockets soap sodium sqlite3

```
