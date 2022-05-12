From: "Torsten Schmits" <git@tryp.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xow: reference firmware from pkgs.xow_dongle-firmware
Date: Thu, 12 May 2022 22:17:59 +0000
Message-ID: <172774.patch.c07adb6e52a5@nixpkgs.nixlore.dev>
In-Reply-To: <172774@nixpkgs.nixlore.dev>
References: <172774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172774/commits/c07adb6e52a5ff60adad5d2fb103cd559c9b4c1b
X-GitHub-Login: tek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 2022-03-28, it isn't installed by the Makefile anymore

https://github.com/medusalix/xow/commit/8b44d8f86d85cff1a8e20d8656e490ca0cc3fc7e

The firmware package was added for xone, but it uses the same file
---
 pkgs/misc/drivers/xow/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
index c084b45d151c..6b9ebcc089e9 100644
--- a/pkgs/misc/drivers/xow/default.nix
+++ b/pkgs/misc/drivers/xow/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, cabextract, fetchurl, fetchFromGitHub, libusb1 }:
+{ lib, stdenv, fetchFromGitHub, libusb1, xow_dongle-firmware }:
 
 stdenv.mkDerivation rec {
   pname = "xow";
@@ -11,11 +11,6 @@ stdenv.mkDerivation rec {
     sha256 = "0q5nr21p4dlx2a99hiivwz6qj9anrqqsdhiz6xi375yqkxis4251";
   };
 
-  firmware = fetchurl {
-    url = "http://download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/07/1cd6a87c-623f-4407-a52d-c31be49e925c_e19f60808bdcbfbd3c3df6be3e71ffc52e43261e.cab";
-    sha256 = "013g1zngxffavqrk5jy934q3bdhsv6z05ilfixdn8dj0zy26lwv5";
-  };
-
   makeFlags = [
     "BUILD=RELEASE"
     "VERSION=${version}-${src.rev}"
@@ -24,15 +19,10 @@ stdenv.mkDerivation rec {
     "MODLDIR=${placeholder "out"}/lib/modules-load.d"
     "MODPDIR=${placeholder "out"}/lib/modprobe.d"
     "SYSDDIR=${placeholder "out"}/lib/systemd/system"
+    "FIRMWARE=${xow_dongle-firmware}/lib/firmware/xow_dongle.bin"
   ];
 
-  postUnpack = ''
-    cabextract -F FW_ACC_00U.bin ${firmware}
-    mv FW_ACC_00U.bin source/firmware.bin
-  '';
-
   enableParallelBuilding = true;
-  nativeBuildInputs = [ cabextract ];
   buildInputs = [ libusb1 ];
 
   meta = with lib; {
