From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gdalMinimal: make libheif optional
Date: Tue, 15 Aug 2023 00:02:51 +0000
Message-ID: <249220.patch.e94ccec27fab@nixpkgs.nixlore.dev>
In-Reply-To: <249220@nixpkgs.nixlore.dev>
References: <249220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249220/commits/e94ccec27fab2e378824e5d7e8524f744ac3e750
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/libraries/gdal/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 77763fe6ccda..ebee9bb625b8 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -5,6 +5,7 @@
 
 , useMinimalFeatures ? false
 , useTiledb ? (!useMinimalFeatures) && !(stdenv.isDarwin && stdenv.isx86_64)
+, useLibHEIF ? (!useMinimalFeatures)
 
 , bison
 , cmake
@@ -106,6 +107,14 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     let
       tileDbDeps = lib.optionals useTiledb [ tiledb ];
+      libHeifDeps = lib.optionals useLibHEIF [
+        libheif
+        dav1d
+        libaom
+        libde265
+        rav1e
+        x265
+      ];
 
       darwinDeps = lib.optionals stdenv.isDarwin [ libiconv ];
       nonDarwinDeps = lib.optionals (!stdenv.isDarwin) [
@@ -127,12 +136,6 @@ stdenv.mkDerivation (finalAttrs: {
       libgeotiff
       geos
       giflib
-      libheif
-      dav1d  # required by libheif
-      libaom  # required by libheif
-      libde265  # required by libheif
-      rav1e  # required by libheif
-      x265  # required by libheif
       hdf4
       hdf5-cpp
       libjpeg
@@ -163,6 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
       python3
       python3.pkgs.numpy
     ] ++ tileDbDeps
+      ++ libHeifDeps
       ++ darwinDeps
       ++ nonDarwinDeps;
 
