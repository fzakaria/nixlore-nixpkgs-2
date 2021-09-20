From: =?utf-8?q?Matthias_Ri=C3=9Fe?= <matthias.risze@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] eccodes: remove top-level `with lib;`
Date: Mon, 20 Sep 2021 13:29:35 +0000
Message-ID: <138706.patch.ce598b2dd104@nixpkgs.nixlore.dev>
In-Reply-To: <138706@nixpkgs.nixlore.dev>
References: <138706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138706/commits/ce598b2dd104a7461dad37837e9f46d10ed51551
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/eccodes/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
index e22c10772300..ad8ee222f7f9 100644
--- a/pkgs/development/libraries/eccodes/default.nix
+++ b/pkgs/development/libraries/eccodes/default.nix
@@ -13,7 +13,6 @@
 , enableOpenMPThreads ? false
 }:
 
-with lib;
 stdenv.mkDerivation rec {
   pname = "eccodes";
   version = "2.23.0";
@@ -36,7 +35,7 @@ stdenv.mkDerivation rec {
     gfortran
   ];
 
-  propagatedBuildInputs = optionals enablePython [
+  propagatedBuildInputs = lib.optionals enablePython [
     pythonPackages.python
     pythonPackages.numpy
   ];
@@ -57,7 +56,7 @@ stdenv.mkDerivation rec {
     ctest -R "eccodes_t_(definitions|calendar|unit_tests|md5|uerra|grib_2nd_order_numValues|julian)" -VV
   '';
 
-  meta = {
+  meta = with lib; {
     homepage = "https://confluence.ecmwf.int/display/ECC/";
     license = licenses.asl20;
     maintainers = with maintainers; [ knedlsepp ];
