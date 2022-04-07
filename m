From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <matthias.risze@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cdo: add eccodes dependency for GRIB files
Date: Thu, 07 Apr 2022 17:32:54 +0000
Message-ID: <167743.patch.669f3e512ba0@nixpkgs.nixlore.dev>
In-Reply-To: <167743@nixpkgs.nixlore.dev>
References: <167743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167743/commits/669f3e512ba05b4e011b640a13500766fa13cc3f
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cdo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/cdo/default.nix b/pkgs/development/libraries/cdo/default.nix
index 6b87aa75e746..9cff8c72e7e3 100644
--- a/pkgs/development/libraries/cdo/default.nix
+++ b/pkgs/development/libraries/cdo/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, curl, hdf5, netcdf
+{ lib, stdenv, fetchurl, curl, hdf5, netcdf, eccodes
 , # build, install and link to a CDI library [default=no]
   enable_cdi_lib ? false
 , # build a completely statically linked CDO binary
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
  # Configure phase
  configureFlags = [
-   "--with-netcdf=${netcdf}" "--with-hdf5=${hdf5}"]
+   "--with-netcdf=${netcdf}" "--with-hdf5=${hdf5}" "--with-eccodes=${eccodes}" ]
    ++ lib.optional (enable_cdi_lib) "--enable-cdi-lib"
    ++ lib.optional (enable_all_static) "--enable-all-static"
    ++ lib.optional (enable_cxx) "--enable-cxx";
