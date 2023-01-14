From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libtiff: reference openimageio2 instead of openimageio in passthru.tests
Date: Sat, 14 Jan 2023 14:35:11 +0000
Message-ID: <210711.patch.5d898d543794@nixpkgs.nixlore.dev>
In-Reply-To: <210711@nixpkgs.nixlore.dev>
References: <210711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210711/commits/5d898d543794bd61c4504dfb85fc771345ccc29a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtiff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index ffed49235286..579abd2c7661 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -16,7 +16,7 @@
 , imagemagick
 , graphicsmagick
 , gdal
-, openimageio
+, openimageio2
 , freeimage
 , imlib
 }:
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   passthru.tests = {
-    inherit libgeotiff imagemagick graphicsmagick gdal openimageio freeimage imlib;
+    inherit libgeotiff imagemagick graphicsmagick gdal openimageio2 freeimage imlib;
     inherit (python3Packages) pillow imread;
   };
 
