From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Fri, 21 Oct 2022 12:06:22 +0000
Message-ID: <186112.c1286873521@nixpkgs.nixlore.dev>
In-Reply-To: <186112@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#issuecomment-1286873521
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woho I got the build process starting :D 

```
diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
index 18388184538..8091001fdd2 100644
--- a/pkgs/servers/search/manticoresearch/default.nix
+++ b/pkgs/servers/search/manticoresearch/default.nix
@@ -1,9 +1,23 @@
-{ lib, stdenv, fetchFromGitHub, fetchurl
-, bison, cmake, flex
-, boost, icu, mariadb-connector-c, re2
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchurl
+, bison
+, cmake
+, flex
+, unixODBC
+, expat
+, postgresql
+, boost
+, icu
+, mariadb-connector-c
+, re2
 }:
+
 let
+
   boost_static = boost.override { enableStatic = true; };
+
   columnar = stdenv.mkDerivation rec {
     pname = "columnar";
     version = "c16-s5"; # see NEED_COLUMNAR_API/NEED_SECONDARY_API in Manticore's GetColumnar.cmake
@@ -22,6 +36,7 @@ let
       platforms = lib.platforms.all;
     };
   };
+
   stemmer = stdenv.mkDerivation {
     pname = "libstemmer";
     version = "2.0.0";
@@ -42,6 +57,7 @@ let
       platforms = lib.platforms.all;
     };
   };
+
 in
 stdenv.mkDerivation rec {
   pname = "manticoresearch";
@@ -54,6 +70,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-samZYwDYgI9jQ7jcoMlpxulSFwmqyt5bkxG+WZ9eXuk=";
   };
 
+  postPatch = ''
+    # Force dynamic linking of RE2 lib
+    sed -i '228s/with_get/with_menu/' CMakeLists.txt
+  '';
+
   nativeBuildInputs = [
     bison
     cmake
@@ -63,28 +84,30 @@ stdenv.mkDerivation rec {
   buildInputs = [
     boost_static
     columnar
+    expat
     icu.dev
     mariadb-connector-c
+    postgresql
     re2
+    unixODBC
   ];
 
   cmakeFlags = [
     "-DMYSQL_CONFIG_EXECUTABLE=${mariadb-connector-c}/bin/mysql_config"
     "-DMYSQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mariadb"
-    "-DRE2_LIBRARY=${re2}/lib/libre2.a"
     "-DSTEMMER_LIBRARY=${stemmer}/lib/libstemmer.o"
     "-DSTEMMER_INCLUDE_DIR=${stemmer}/include"
     "-DWITH_GALERA=0"
     "-DWITH_ICU_FORCE_STATIC=0"
-    "-DWITH_RE2_FORCE_STATIC=0"
     "-DWITH_STEMMER_FORCE_STATIC=0"
+    "-DWITH_RE2_FORCE_STATIC=0"
   ];
 
-  meta = {
+  meta = with lib; {
     description = "Easy to use open source fast database for search";
     homepage = "https://manticoresearch.com";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ jdelStrother ];
-    platforms = lib.platforms.all;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ jdelStrother ];
+    platforms = platforms.all;
   };
 }
```
