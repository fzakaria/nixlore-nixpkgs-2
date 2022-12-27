From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot.loader.raspberryPi.uboot: add Raspberry Pi 4 support
Date: Tue, 27 Dec 2022 13:29:43 +0000
Message-ID: <207970.patch.296da1f2318f@nixpkgs.nixlore.dev>
In-Reply-To: <207970@nixpkgs.nixlore.dev>
References: <207970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207970/commits/296da1f2318f6f6880c16629f531581121621663
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/raspberrypi/raspberrypi.nix   |  4 ---
 .../boot/loader/raspberrypi/uboot-builder.nix |  7 ++++-
 .../boot/loader/raspberrypi/uboot-builder.sh  | 27 ++++++++++++-------
 3 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
index 9c9bee93de8a..4122b02372ce 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix
@@ -117,8 +117,6 @@ in
 
           It is possible it already did not work like you expected.
 
-          It never worked on the Raspberry Pi 4 family.
-
           These options will be removed by NixOS 24.11.
         ''
       ];
@@ -131,8 +129,6 @@ in
 
           It is possible it already did not work like you expected.
 
-          It never worked on the Raspberry Pi 4 family.
-
           These options will be removed by NixOS 24.11.
         ''
       ];
diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.nix
index a4352ab9a240..23aa5c9ea207 100644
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
+      throw "Unsupported Raspberry Pi version: ${version}";
 
   extlinuxConfBuilder =
     import ../generic-extlinux-compatible/extlinux-conf-builder.nix {
diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
index ea591427179f..f350f7dda10d 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
+++ b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
@@ -21,15 +21,24 @@ copyForced() {
 
 # Add the firmware files
 fwdir=@firmware@/share/raspberrypi/boot/
-copyForced $fwdir/bootcode.bin  $target/bootcode.bin
-copyForced $fwdir/fixup.dat     $target/fixup.dat
-copyForced $fwdir/fixup_cd.dat  $target/fixup_cd.dat
-copyForced $fwdir/fixup_db.dat  $target/fixup_db.dat
-copyForced $fwdir/fixup_x.dat   $target/fixup_x.dat
-copyForced $fwdir/start.elf     $target/start.elf
-copyForced $fwdir/start_cd.elf  $target/start_cd.elf
-copyForced $fwdir/start_db.elf  $target/start_db.elf
-copyForced $fwdir/start_x.elf   $target/start_x.elf
+copyForced $fwdir/bcm2711-rpi-4-b.dtb  $target/bcm2711-rpi-4-b.dtb
+copyForced $fwdir/bootcode.bin         $target/bootcode.bin
+copyForced $fwdir/fixup.dat            $target/fixup.dat
+copyForced $fwdir/fixup4.dat           $target/fixup4.dat
+copyForced $fwdir/fixup4cd.dat         $target/fixup4cd.dat
+copyForced $fwdir/fixup4db.dat         $target/fixup4db.dat
+copyForced $fwdir/fixup4x.dat          $target/fixup4x.dat
+copyForced $fwdir/fixup_cd.dat         $target/fixup_cd.dat
+copyForced $fwdir/fixup_db.dat         $target/fixup_db.dat
+copyForced $fwdir/fixup_x.dat          $target/fixup_x.dat
+copyForced $fwdir/start.elf            $target/start.elf
+copyForced $fwdir/start4.elf           $target/start4.elf
+copyForced $fwdir/start4cd.elf         $target/start4cd.elf
+copyForced $fwdir/start4db.elf         $target/start4db.elf
+copyForced $fwdir/start4x.elf          $target/start4x.elf
+copyForced $fwdir/start_cd.elf         $target/start_cd.elf
+copyForced $fwdir/start_db.elf         $target/start_db.elf
+copyForced $fwdir/start_x.elf          $target/start_x.elf
 
 # Add the uboot file
 copyForced @uboot@/u-boot.bin $target/u-boot-rpi.bin
