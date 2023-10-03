From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ubootRaspberryPi*: add patch to fix bootstd behavior
Date: Tue, 03 Oct 2023 02:42:18 +0000
Message-ID: <258701.patch.6a12107f231b@nixpkgs.nixlore.dev>
In-Reply-To: <258701@nixpkgs.nixlore.dev>
References: <258701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258701/commits/6a12107f231b8936dc9c98a741922a3702015029
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch enables the raspberry pi (and really any board using standard
boot without BOOTSTD_FULL) to boot properly when `boot_targets` only
specifies the uclass of the device to boot from (e.g. "mmc" rather than
"mmc0").
---
 ...configs-rpi-allow-for-bigger-kernels.patch | 46 -------------------
 ...001-rpi.env-allow-for-bigger-kernels.patch | 46 +++++++++++++++++++
 pkgs/misc/uboot/default.nix                   |  7 ++-
 3 files changed, 52 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch
 create mode 100644 pkgs/misc/uboot/0001-rpi.env-allow-for-bigger-kernels.patch

diff --git a/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch b/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch
deleted file mode 100644
index 1d55a8d0afcc..000000000000
--- a/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-From 05769cd401f443f29547dbacd1b722e9a099b66b Mon Sep 17 00:00:00 2001
-From: Jared Baur <jaredbaur@fastmail.com>
-Date: Mon, 2 Oct 2023 18:32:34 -0700
-Subject: [PATCH] configs/rpi: allow for bigger kernels
-
----
- board/raspberrypi/rpi/rpi.env | 16 ++++++++--------
- 1 file changed, 8 insertions(+), 8 deletions(-)
-
-diff --git a/board/raspberrypi/rpi/rpi.env b/board/raspberrypi/rpi/rpi.env
-index 30228285ed..0327ef74fa 100644
---- a/board/raspberrypi/rpi/rpi.env
-+++ b/board/raspberrypi/rpi/rpi.env
-@@ -55,11 +55,11 @@ dfu_alt_info+=zImage fat 0 1
-  * more than ~700M away from the start of the kernel image but this number can
-  * be larger OR smaller depending on e.g. the 'vmalloc=xxxM' command line
-  * parameter given to the kernel. So reserving memory from low to high
-- * satisfies this constraint again. Reserving 1M at 0x02600000-0x02700000 for
-- * the DTB leaves rest of the free RAM to the initrd starting at 0x02700000.
-+ * satisfies this constraint again. Reserving 1M at 0x04700000-0x04800000 for
-+ * the DTB leaves rest of the free RAM to the initrd starting at 0x04800000.
-  * Even with the smallest possible CPU-GPU memory split of the CPU getting
-- * only 64M, the remaining 25M starting at 0x02700000 should allow quite
-- * large initrds before they start colliding with U-Boot.
-+ * only 64M, the remaining 8M starting at 0x04800000 should allow reasonably
-+ * sized initrds before they start colliding with U-Boot.
-  */
- #ifdef CONFIG_ARM64
- fdt_high=ffffffffffffffff
-@@ -69,9 +69,9 @@ fdt_high=ffffffff
- initrd_high=ffffffff
- #endif
- kernel_addr_r=0x00080000
--scriptaddr=0x02400000
--pxefile_addr_r=0x02500000
--fdt_addr_r=0x02600000
--ramdisk_addr_r=0x02700000
-+scriptaddr=0x04500000
-+pxefile_addr_r=0x04600000
-+fdt_addr_r=0x04700000
-+ramdisk_addr_r=0x04800000
- 
- boot_targets=mmc usb pxe dhcp
--- 
-2.42.0
-
diff --git a/pkgs/misc/uboot/0001-rpi.env-allow-for-bigger-kernels.patch b/pkgs/misc/uboot/0001-rpi.env-allow-for-bigger-kernels.patch
new file mode 100644
index 000000000000..5c4ffdd678d7
--- /dev/null
+++ b/pkgs/misc/uboot/0001-rpi.env-allow-for-bigger-kernels.patch
@@ -0,0 +1,46 @@
+From 30c64236cca889cc54e9100d050cef2715692c72 Mon Sep 17 00:00:00 2001
+From: Jared Baur <jaredbaur@fastmail.com>
+Date: Fri, 6 Oct 2023 23:34:57 -0700
+Subject: [PATCH 1/2] rpi.env: allow for bigger kernels
+
+---
+ board/raspberrypi/rpi/rpi.env | 16 ++++++++--------
+ 1 file changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/board/raspberrypi/rpi/rpi.env b/board/raspberrypi/rpi/rpi.env
+index 30228285ed..0327ef74fa 100644
+--- a/board/raspberrypi/rpi/rpi.env
++++ b/board/raspberrypi/rpi/rpi.env
+@@ -55,11 +55,11 @@ dfu_alt_info+=zImage fat 0 1
+  * more than ~700M away from the start of the kernel image but this number can
+  * be larger OR smaller depending on e.g. the 'vmalloc=xxxM' command line
+  * parameter given to the kernel. So reserving memory from low to high
+- * satisfies this constraint again. Reserving 1M at 0x02600000-0x02700000 for
+- * the DTB leaves rest of the free RAM to the initrd starting at 0x02700000.
++ * satisfies this constraint again. Reserving 1M at 0x04700000-0x04800000 for
++ * the DTB leaves rest of the free RAM to the initrd starting at 0x04800000.
+  * Even with the smallest possible CPU-GPU memory split of the CPU getting
+- * only 64M, the remaining 25M starting at 0x02700000 should allow quite
+- * large initrds before they start colliding with U-Boot.
++ * only 64M, the remaining 8M starting at 0x04800000 should allow reasonably
++ * sized initrds before they start colliding with U-Boot.
+  */
+ #ifdef CONFIG_ARM64
+ fdt_high=ffffffffffffffff
+@@ -69,9 +69,9 @@ fdt_high=ffffffff
+ initrd_high=ffffffff
+ #endif
+ kernel_addr_r=0x00080000
+-scriptaddr=0x02400000
+-pxefile_addr_r=0x02500000
+-fdt_addr_r=0x02600000
+-ramdisk_addr_r=0x02700000
++scriptaddr=0x04500000
++pxefile_addr_r=0x04600000
++fdt_addr_r=0x04700000
++ramdisk_addr_r=0x04800000
+ 
+ boot_targets=mmc usb pxe dhcp
+-- 
+2.42.0
+
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 9f8548709797..6de4d1f2671b 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -21,6 +21,7 @@
 , armTrustedFirmwareRK3399
 , armTrustedFirmwareS905
 , buildPackages
+, fetchpatch2
 }:
 
 let
@@ -47,7 +48,11 @@ let
     src = if src == null then defaultSrc else src;
 
     patches = [
-      ./0001-configs-rpi-allow-for-bigger-kernels.patch
+      ./0001-rpi.env-allow-for-bigger-kernels.patch
+      (fetchpatch2 {
+        url = "https://patchwork.ozlabs.org/project/uboot/patch/20230923205017.1754340-1-sjg@chromium.org/raw/";
+        hash = "sha256-GJHmfYDmJjqHBY+fgkyHrqyJYMzgvJksHXSZz8sK1A8=";
+      })
     ] ++ extraPatches;
 
     postPatch = ''
