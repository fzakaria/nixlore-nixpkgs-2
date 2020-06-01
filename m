From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] php.extensions: fix generating files
Date: Mon, 01 Jun 2020 21:25:40 +0000
Message-ID: <89329.patch.c059c8ecb969@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329/commits/c059c8ecb969a8a96e5d3fe317b434376c131502
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index bff1b7903d73..6922f87343bf 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, pkgs, fetchgit, php, autoconf, pkgconfig, re2c
+{ stdenv, lib, pkgs, fetchgit, php, autoconf, automake, bison, flex, pkgconfig, re2c
 , gettext, bzip2, curl, libxml2, openssl, gmp, icu64, oniguruma, libsodium
 , html-tidy, libzip, zlib, pcre, pcre2, libxslt, aspell, openldap, cyrus_sasl
 , uwimap, pam, libiconv, enchant1, libXpm, gd, libwebp, libjpeg, libpng
@@ -200,17 +200,26 @@ in
       extensionName = name;
 
       inherit (php.unwrapped) version src;
-      sourceRoot = "source/ext/${name}";
 
       enableParallelBuilding = true;
-      nativeBuildInputs = [ php.unwrapped autoconf pkgconfig re2c ];
+      nativeBuildInputs = [ php.unwrapped autoconf automake bison flex pkgconfig re2c ];
       inherit configureFlags internalDeps buildInputs
         zendExtension doCheck;
 
       prePatch = "pushd ../..";
       postPatch = "popd";
 
-      preConfigure = ''
+      preConfigure =
+      # A wrapper around Autoconf that generates files to build PHP on *nix systems
+        lib.optionalString (lib.versionOlder php.version "7.4") ''
+        ./buildconf --copy --force
+        ./genfiles
+      ''
+      + lib.optionalString (lib.versionAtLeast php.version "7.4") ''
+        ./buildconf --force
+        ./scripts/dev/genfiles
+      '' + ''
+        cd ext/${name}
         nullglobRestore=$(shopt -p nullglob)
         shopt -u nullglob   # To make ?-globbing work
 
