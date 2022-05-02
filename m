From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] raspberrypi-eeprom: passthru.version
Date: Mon, 02 May 2022 19:56:48 +0000
Message-ID: <171308.patch.3406a2c79832@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/3406a2c79832beca89b88f8d533bec025ca30b26
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/raspberrypi-eeprom/default.nix      | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
index 63ab388eb61f..1efb34e7f230 100644
--- a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
+++ b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
@@ -1,15 +1,28 @@
-{ stdenvNoCC, lib, fetchFromGitHub, makeWrapper
-, python3, binutils-unwrapped, findutils, kmod, pciutils, libraspberrypi
+{ stdenvNoCC
+, lib
+, fetchFromGitHub
+, makeWrapper
+, python3
+, binutils-unwrapped
+, findutils
+, kmod
+, pciutils
+, libraspberrypi
 }:
+
+let verinfo = {
+  version = "2022-12-07";
+  rev = "6e79e995bbc75c5fdd5305bd7fe029758cfade2f";
+  hash = "sha256-/Q9zj/Hn/8S7bF1CN6ZCg705VYU+QUagNr4RNgZl+oA=";
+}; in
 stdenvNoCC.mkDerivation rec {
   pname = "raspberrypi-eeprom";
-  version = "2022.12.07-138a1";
+  version = verinfo.version;
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "rpi-eeprom";
-    rev = "v${version}";
-    hash = "sha256-/Q9zj/Hn/8S7bF1CN6ZCg705VYU+QUagNr4RNgZl+oA=";
+    inherit (verinfo) rev hash;
   };
 
   buildInputs = [ python3 ];
@@ -49,6 +62,8 @@ stdenvNoCC.mkDerivation rec {
     done
   '';
 
+  passthru.verinfo = verinfo;
+
   meta = with lib; {
     description = "Installation scripts and binaries for the closed sourced Raspberry Pi 4 EEPROMs";
     homepage = "https://www.raspberrypi.org/documentation/hardware/raspberrypi/booteeprom.md";
