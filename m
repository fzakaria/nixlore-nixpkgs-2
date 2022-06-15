From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gdal: 3.4.2 -> 3.5.0.3
Date: Wed, 15 Jun 2022 21:18:03 +0000
Message-ID: <177801.patch.983b5c7b43bc@nixpkgs.nixlore.dev>
In-Reply-To: <177801@nixpkgs.nixlore.dev>
References: <177801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177801/commits/983b5c7b43bcca3dd9222841b6e64ee4215003ae
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index bec478c66bd9..b92fd6daac62 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -7,17 +7,15 @@ with lib;
 
 stdenv.mkDerivation rec {
   pname = "gdal";
-  version = "3.4.2";
+  version = "3.5.0.3";
 
   src = fetchFromGitHub {
     owner = "OSGeo";
     repo = "gdal";
     rev = "v${version}";
-    sha256 = "sha256-bE55VV0SrG8nxCLdpODRalnuAkn+olRdMLUjduavj6M=";
+    hash = "sha256-iNYV86mLM6XuCxtBDcD03Wlf6Uaih4B9IXrMJy1oeOU=";
   };
 
-  sourceRoot = "source/gdal";
-
   nativeBuildInputs = [ autoreconfHook pkg-config unzip ];
 
   buildInputs = [
@@ -90,7 +88,7 @@ stdenv.mkDerivation rec {
   # preCheck rather than preInstallCheck because this is what pytestCheckHook
   # calls (coming from the python world)
   preCheck = ''
-    pushd ../autotest
+    pushd autotest
     # something has made files here read-only by this point
     chmod -R u+w .
 
@@ -115,6 +113,8 @@ stdenv.mkDerivation rec {
     # https://github.com/OSGeo/gdal/issues/5523
     "test_transformer_dem_overrride_srs"
     "test_osr_ct_options_area_of_interest"
+    # ValueError: ZIP does not support timestamps before 1980
+    "test_sentinel2_zipped"
   ] ++ lib.optionals (!stdenv.isx86_64) [
     # likely precision-related expecting x87 behaviour
     "test_jp2openjpeg_22"
@@ -123,7 +123,7 @@ stdenv.mkDerivation rec {
     "test_rda_download_queue"
   ];
   postCheck = ''
-    popd # ../autotest
+    popd # autotest
   '';
 
   meta = {
