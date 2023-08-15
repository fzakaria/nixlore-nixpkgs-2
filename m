From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gdal: make armadillo and netcdf optional
Date: Tue, 15 Aug 2023 00:02:54 +0000
Message-ID: <249220.patch.b5599edd2687@nixpkgs.nixlore.dev>
In-Reply-To: <249220@nixpkgs.nixlore.dev>
References: <249220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249220/commits/b5599edd268797558845f3469f39185278e2f32c
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/libraries/gdal/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 76fa7773b777..36a49ad038f5 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -12,6 +12,8 @@
 , usePoppler ? (!useMinimalFeatures)
 , useArrow ? (!useMinimalFeatures)
 , useHDF ? (!useMinimalFeatures)
+, useNetCDF ? (!useMinimalFeatures)
+, useArmadillo ? (!useMinimalFeatures)
 
 , bison
 , cmake
@@ -133,6 +135,8 @@ stdenv.mkDerivation (finalAttrs: {
         hdf4
         hdf5-cpp
       ];
+      netCdfDeps = lib.optionals useNetCDF [ netcdf ];
+      armadilloDeps = lib.optionals useArmadillo [ armadillo ];
 
       darwinDeps = lib.optionals stdenv.isDarwin [ libiconv ];
       nonDarwinDeps = lib.optionals (!stdenv.isDarwin) ([
@@ -141,7 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
         xercesc
       ] ++ arrowDeps);
     in [
-      armadillo
       c-blosc
       brunsli
       cfitsio
@@ -159,7 +162,6 @@ stdenv.mkDerivation (finalAttrs: {
       xz
       libxml2
       lz4
-      netcdf
       openjpeg
       openssl
       pcre2
@@ -183,6 +185,8 @@ stdenv.mkDerivation (finalAttrs: {
       ++ popplerDeps
       ++ arrowDeps
       ++ hdfDeps
+      ++ netCdfDeps
+      ++ armadilloDeps
       ++ darwinDeps
       ++ nonDarwinDeps;
 
