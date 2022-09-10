From: =?utf-8?q?Micha=C5=82_Mieszczak?= <michal@mieszczak.com.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] qmk: 1.1.0 -> 1.1.1
Date: Sat, 10 Sep 2022 16:55:06 +0000
Message-ID: <190701.patch.eb990ed56d7b@nixpkgs.nixlore.dev>
In-Reply-To: <190701@nixpkgs.nixlore.dev>
References: <190701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190701/commits/eb990ed56d7b9803737afba49ed310c79ebf4f25
X-GitHub-Login: stnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qmk/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
index e7c02c6942d0..144038f60f41 100644
--- a/pkgs/tools/misc/qmk/default.nix
+++ b/pkgs/tools/misc/qmk/default.nix
@@ -5,16 +5,17 @@
 , dfu-programmer
 , dfu-util
 , gcc-arm-embedded
+, gnumake
 , teensy-loader-cli
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "qmk";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-dxV3yeaOt/4IlpurNq60IHE6UlBi3OUqBu2kDajNpeE=";
+    sha256 = "sha256-3QKOCevNYfi9+MuCkp36/A4AfZelo4A7RYGbRkF3Mmk=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
@@ -27,12 +28,13 @@ python3.pkgs.buildPythonApplication rec {
     appdirs
     argcomplete
     colorama
-    qmk-dotty-dict
+    dotty-dict
     hid
     hjson
     jsonschema
     milc
     pygments
+    pyserial
     pyusb
     pillow
   ] ++ [ # Binaries need to be in the path so this is in propagatedBuildInputs
@@ -41,6 +43,7 @@ python3.pkgs.buildPythonApplication rec {
     dfu-util
     teensy-loader-cli
     gcc-arm-embedded
+    gnumake
     pkgsCross.avr.buildPackages.binutils
     pkgsCross.avr.buildPackages.binutils.bintools
     pkgsCross.avr.buildPackages.gcc8
