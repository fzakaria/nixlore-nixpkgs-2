From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php80
Date: Tue, 17 Nov 2020 23:04:04 +0000
Message-ID: <104107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104107
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
PHP 8.0

The RC5 is out. The final is scheduled for 26 November. https://wiki.php.net/todo/php80

I tried to package it by fails by a weird error
```
/nix/store/x3z2av5wkxmdmr77hd7rmvw7cbzml4kw-php-8.0.0RC5-dev/include/php/ext/pcre/php_pcre.h:23:10: fatal error: pcre2.h: No such file or directory
   23 | #include "pcre2.h"
      |          ^~~~~~~~~
```
I am not sure if that is an error in PHP configure or passed arguments. The pcre2 is passed as arguments.
That's my change:
```patch
From 2fdbc47e068079e9662e1e4841db220d7d8b1161 Mon Sep 17 00:00:00 2001
From: Soner Sayakci <s.sayakci@shopware.com>
Date: Wed, 18 Nov 2020 00:00:43 +0100
Subject: [PATCH] init php80

---
 pkgs/development/interpreters/php/8.0.nix     | 17 +++++++++++++++++
 pkgs/development/interpreters/php/generic.nix |  2 +-
 pkgs/top-level/all-packages.nix               |  6 ++++++
 3 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/php/8.0.nix

diff --git a/pkgs/development/interpreters/php/8.0.nix b/pkgs/development/interpreters/php/8.0.nix
new file mode 100644
index 00000000000..21c3c0be4bf
--- /dev/null
+++ b/pkgs/development/interpreters/php/8.0.nix
@@ -0,0 +1,17 @@
+{ callPackage, lib, stdenv, nixosTests, ... }@_args:
+
+let
+  generic = (import ./generic.nix) _args;
+
+  base = callPackage generic (_args // {
+    version = "8.0.0RC5";
+    sha256 = "0hr7bwdrlshn2rbal99210j6079z2lc96sw5di1k2wylzg33wx8i";
+  });
+
+in base.withExtensions ({ all, ... }: with all; ([
+  bcmath calendar curl ctype dom exif fileinfo filter ftp gd
+  gettext gmp iconv intl ldap mbstring mysqli mysqlnd opcache
+  openssl pcntl pdo pdo_mysql pdo_odbc pdo_pgsql pdo_sqlite pgsql
+  posix readline session simplexml sockets soap sodium sqlite3
+  tokenizer xmlreader xmlwriter zip zlib
+] ++ lib.optionals (!stdenv.isDarwin) [ imap ]))
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 6f0f5c40120..fa3926ac91d 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -250,7 +250,7 @@ let
           '';
 
           src = fetchurl {
-            url = "https://www.php.net/distributions/php-${version}.tar.bz2";
+            url = [ "https://www.php.net/distributions/php-${version}.tar.bz2" "https://downloads.php.net/~carusogabriel/" ];
             inherit sha256;
           };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7429bbda5b4..b161441d899 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10387,6 +10387,12 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
   phpExtensions = php74Extensions;
   phpPackages = php74Packages;
 
+  php80 = callPackage ../development/interpreters/php/8.0.nix {
+    stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
+  };
+  php80Extensions = recurseIntoAttrs php80.extensions;
+  php80Packages = recurseIntoAttrs php80.packages;
+
   # Import PHP74 interpreter, extensions and packages
   php74 = callPackage ../development/interpreters/php/7.4.nix {
     stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
-- 
2.20.1
```
Have someone an idea what the problem could be?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104107
