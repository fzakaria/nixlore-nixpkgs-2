From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos rpi bootloader: install files for rpi4
Date: Wed, 10 Feb 2021 20:58:47 +0000
Message-ID: <112677.patch.d2fd0025cc28@nixpkgs.nixlore.dev>
In-Reply-To: <112677@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677/commits/d2fd0025cc28f7f099b54a91c5b8b7c464ed2082
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/raspberrypi/raspberrypi.nix   |  3 +++
 .../boot/loader/raspberrypi/uboot-builder.nix |  8 +++++-
 .../boot/loader/raspberrypi/uboot-builder.sh  | 26 ++++++++++++++++---
 3 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
index 1023361f0b1f..d4e7debdfb53 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
@@ -37,6 +37,9 @@ let
     '' else ''
       kernel=kernel.img
       initramfs initrd followkernel
+    '') + (optional (cfg.version == 4) ''
+      enable_gic=1
+      armstub=armstub8-gic.bin
     '') + optional (cfg.firmwareConfig != null) cfg.firmwareConfig);
 
 in
diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix
index a4352ab9a240..6db4b0faae9e 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix
@@ -15,8 +15,13 @@ let
         pkgs.ubootRaspberryPi3_64bit
       else
         pkgs.ubootRaspberryPi3_32bit
+    else if version == 4 then
+      if isAarch64 then
+        pkgs.ubootRaspberryPi4_64bit
+      else
+        pkgs.ubootRaspberryPi4_32bit
     else
-      throw "U-Boot is not yet supported on the raspberry pi 4.";
+      throw "U-Boot is not yet supported on the raspberry pi ${toString version}.";
 
   extlinuxConfBuilder =
     import ../generic-extlinux-compatible/extlinux-conf-builder.nix {
@@ -29,6 +34,7 @@ pkgs.substituteAll {
   inherit (pkgs) bash;
   path = [pkgs.coreutils pkgs.gnused pkgs.gnugrep];
   firmware = pkgs.raspberrypifw;
+  armstubs = pkgs.raspberrypi-armstubs;
   inherit uboot;
   inherit configTxt;
   inherit extlinuxConfBuilder;
diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
index ea591427179f..c61813ef2cbc 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
+++ b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
@@ -12,7 +12,8 @@ done
 copyForced() {
     local src="$1"
     local dst="$2"
-    cp $src $dst.tmp
+    cp -r $src $dst.tmp
+    rm -rf $dst
     mv $dst.tmp $dst
 }
 
@@ -21,6 +22,7 @@ copyForced() {
 
 # Add the firmware files
 fwdir=@firmware@/share/raspberrypi/boot/
+copyForced $fwdir/overlays  $target/overlays
 copyForced $fwdir/bootcode.bin  $target/bootcode.bin
 copyForced $fwdir/fixup.dat     $target/fixup.dat
 copyForced $fwdir/fixup_cd.dat  $target/fixup_cd.dat
@@ -31,8 +33,26 @@ copyForced $fwdir/start_cd.elf  $target/start_cd.elf
 copyForced $fwdir/start_db.elf  $target/start_db.elf
 copyForced $fwdir/start_x.elf   $target/start_x.elf
 
+# Add the config.txt
+copyForced @configTxt@ $target/config.txt
+
 # Add the uboot file
 copyForced @uboot@/u-boot.bin $target/u-boot-rpi.bin
 
-# Add the config.txt
-copyForced @configTxt@ $target/config.txt
+# Add the raspberry pi 4 specific files
+if [[ "@version@" == "4" ]]; then
+    copyForced @armstubs@/armstub8-gic.bin $target/armstub8-gic.bin
+
+    copyForced $fwdir/fixup4.dat    $target/fixup4.dat
+    copyForced $fwdir/fixup4cd.dat  $target/fixup4cd.dat
+    copyForced $fwdir/fixup4db.dat  $target/fixup4db.dat
+    copyForced $fwdir/fixup4x.dat   $target/fixup4x.dat
+    copyForced $fwdir/start4.elf    $target/start4.elf
+    copyForced $fwdir/start4cd.elf  $target/start4cd.elf
+    copyForced $fwdir/start4db.elf  $target/start4db.elf
+    copyForced $fwdir/start4x.elf   $target/start4x.elf
+
+    copyForced @firmware@/share/raspberrypi/boot/bcm2711-rpi-4-b.dtb $target/bcm2711-rpi-4-b.dtb
+    copyForced @firmware@/share/raspberrypi/boot/bcm2711-rpi-400.dtb $target/bcm2711-rpi-400.dtb
+    copyForced @firmware@/share/raspberrypi/boot/bcm2711-rpi-cm4.dtb $target/bcm2711-rpi-cm4.dtb
+fi
