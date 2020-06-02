From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.extensions.mysqlnd: Fix compression support
Date: Tue, 02 Jun 2020 09:37:28 +0000
Message-ID: <89266.c637421271@nixpkgs.nixlore.dev>
In-Reply-To: <89266@nixpkgs.nixlore.dev>
References: <89266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89266#issuecomment-637421271
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that seems to work: https://github.com/php/php-src/pull/5655


```patch
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 82c68c2127d..63243266702 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, pkgs, fetchgit, php, autoconf, pkgconfig, re2c
+{ stdenv, lib, pkgs, fetchgit, fetchpatch, php, autoconf, pkgconfig, re2c
 , gettext, bzip2, curl, libxml2, openssl, gmp, icu, oniguruma, libsodium
 , html-tidy, libzip, zlib, pcre, pcre2, libxslt, aspell, openldap, cyrus_sasl
 , uwimap, pam, libiconv, enchant1, libXpm, gd, libwebp, libjpeg, libpng
@@ -983,14 +983,14 @@ in
         # The configure script doesn't correctly add library link
         # flags, so we add them to the variable used by the Makefile
         # when linking.
-        MYSQLND_SHARED_LIBADD = "-lssl -lcrypto -lz";
+        MYSQLND_SHARED_LIBADD = "-lssl -lcrypto";
         # The configure script builds a config.h which is never
         # included. Let's include it in the main header file
         # included by all .c-files.
         patches = [
           (pkgs.writeText "mysqlnd_config.patch" ''
-            --- a/mysqlnd.h
-            +++ b/mysqlnd.h
+            --- a/ext/mysqlnd/mysqlnd.h
+            +++ b/ext/mysqlnd/mysqlnd.h
             @@ -1,3 +1,6 @@
             +#ifdef HAVE_CONFIG_H
             +#include "config.h"
@@ -999,7 +999,20 @@ in
                +----------------------------------------------------------------------+
                | Copyright (c) The PHP Group                                          |
           '')
+        ] ++ lib.optionals (!lib.versionOlder php.version "7.4") [
+          # Fix compression support
+          # https://github.com/php/php-src/pull/5655
+          (fetchpatch {
+            url = "https://github.com/php/php-src/commit/fd852e5896c506a501642b8cd6c5620bfa0cbd36.patch";
+            sha256 = "xhmEAzulTmcfXSIYIFHWHnq3s4zw4nKhwXJgRNMQ3Rk=";
+          })
         ];
+
+        # mkExtension sets sourceRoot to the extension directory
+        # so we need this in order to avoid fiddling with patches.
+        prePatch = ''pushd ../..'';
+        postPatch = ''popd'';
+
         postPhpize = lib.optionalString (lib.versionOlder php.version "7.4") ''
           substituteInPlace configure --replace '$OPENSSL_LIBDIR' '${openssl}/lib' \
                                       --replace '$OPENSSL_INCDIR' '${openssl.dev}/include'
```

```ShellSession
$ nix shell -f . 'php' -L -c php -r 'phpinfo();' | grep Compression
Compression => supported
```
