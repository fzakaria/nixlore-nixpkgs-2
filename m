From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php80
Date: Wed, 18 Nov 2020 01:16:21 +0000
Message-ID: <104107.c729312876@nixpkgs.nixlore.dev>
In-Reply-To: <104107@nixpkgs.nixlore.dev>
References: <104107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104107#issuecomment-729312876
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `php80.extensions.mbstring` now depends on `pcre2`, it can be fixed as follows (also had to correct your `src` URL):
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
+            url = [ "https://www.php.net/distributions/php-${version}.tar.bz2" "https://downloads.php.net/~carusogabriel/php-${version}.tar.bz2" ];
             inherit sha256;
           };
 
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index d4518b60d24..bf400df950f 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -341,7 +341,13 @@ in
           "LDAP_LIBDIR=${openldap.out}/lib"
         ] ++ lib.optional stdenv.isLinux "--with-ldap-sasl=${cyrus_sasl.dev}";
         doCheck = false; }
-      { name = "mbstring"; buildInputs = [ oniguruma ]; doCheck = false; }
+      { name = "mbstring";
+        buildInputs = [
+          oniguruma
+        ] ++ lib.optionals (lib.versionAtLeast php.version "8.0") [
+          pcre'
+        ];
+        doCheck = false; }
       { name = "mysqli";
         internalDeps = [ php.extensions.mysqlnd ];
         configureFlags = [ "--with-mysqli=mysqlnd" "--with-mysql-sock=/run/mysqld/mysqld.sock" ];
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
This is the [relevant commit](https://github.com/php/php-src/commit/2386f655d8181456c66241fd8ceb008bd995a31c). Weirdly, it still wants oniguruma.
