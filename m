From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gdalMinimal: make database support optional
Date: Tue, 15 Aug 2023 00:02:52 +0000
Message-ID: <249220.patch.964d50f5230a@nixpkgs.nixlore.dev>
In-Reply-To: <249220@nixpkgs.nixlore.dev>
References: <249220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249220/commits/964d50f5230a6586acdc595bb189a4edd5f2327e
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/libraries/gdal/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index ebee9bb625b8..fa89d4b726f4 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -6,6 +6,9 @@
 , useMinimalFeatures ? false
 , useTiledb ? (!useMinimalFeatures) && !(stdenv.isDarwin && stdenv.isx86_64)
 , useLibHEIF ? (!useMinimalFeatures)
+, useLibJXL ? (!useMinimalFeatures)
+, useMysql ? (!useMinimalFeatures)
+, usePostgres ? (!useMinimalFeatures)
 
 , bison
 , cmake
@@ -115,6 +118,12 @@ stdenv.mkDerivation (finalAttrs: {
         rav1e
         x265
       ];
+      libJxlDeps = lib.optionals useLibJXL [
+        libjxl
+        libhwy
+      ];
+      mysqlDeps = lib.optionals useMysql [ libmysqlclient ];
+      postgresDeps = lib.optionals usePostgres [ postgresql ];
 
       darwinDeps = lib.optionals stdenv.isDarwin [ libiconv ];
       nonDarwinDeps = lib.optionals (!stdenv.isDarwin) [
@@ -140,20 +149,16 @@ stdenv.mkDerivation (finalAttrs: {
       hdf5-cpp
       libjpeg
       json_c
-      libjxl
-      libhwy  # required by libjxl
       lerc
       xz
       libxml2
       lz4
-      libmysqlclient
       netcdf
       openjpeg
       openssl
       pcre2
       libpng
       poppler
-      postgresql
       proj
       qhull
       libspatialite
@@ -167,6 +172,9 @@ stdenv.mkDerivation (finalAttrs: {
       python3.pkgs.numpy
     ] ++ tileDbDeps
       ++ libHeifDeps
+      ++ libJxlDeps
+      ++ mysqlDeps
+      ++ postgresDeps
       ++ darwinDeps
       ++ nonDarwinDeps;
 
