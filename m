From: "takov751" <40316768+takov751@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] bigger kernel patch fixed
Date: Tue, 28 Feb 2023 11:07:23 +0000
Message-ID: <218789.patch.205d6c39627c@nixpkgs.nixlore.dev>
In-Reply-To: <218789@nixpkgs.nixlore.dev>
References: <218789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218789/commits/205d6c39627cb1de8ff7d058ca6b0404461b3427
X-GitHub-Login: takov751
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...configs-rpi-allow-for-bigger-kernels.patch | 49 ++++++++-----------
 pkgs/misc/uboot/default.nix                   |  3 +-
 2 files changed, 22 insertions(+), 30 deletions(-)

diff --git a/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch b/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch
index 3a6fbeaef411..82d6acd579b5 100644
--- a/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch
+++ b/pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch
@@ -1,17 +1,14 @@
-From 3d0ce353cf62efea11aa88f814aa23bf8c04acc9 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Milan=20P=C3=A4ssler?= <milan@petabyte.dev>
-Date: Mon, 11 Jan 2021 15:13:10 +0100
-Subject: [PATCH] configs/rpi: allow for bigger kernels
+commit 78eef95be18ade3587f29e562e00ed173142577f
+Author: takov751 <takov751@tutanota.com>
+Date:   Tue Feb 28 12:38:06 2023 +0000
 
----
- include/configs/rpi.h | 16 ++++++++--------
- 1 file changed, 8 insertions(+), 8 deletions(-)
+    patch kernel size
 
 diff --git a/include/configs/rpi.h b/include/configs/rpi.h
-index 834f1cd..10ab1e7 100644
+index 4da982f735..a187d25e81 100644
 --- a/include/configs/rpi.h
 +++ b/include/configs/rpi.h
-@@ -153,20 +153,20 @@
+@@ -107,20 +107,20 @@
   * more than ~700M away from the start of the kernel image but this number can
   * be larger OR smaller depending on e.g. the 'vmalloc=xxxM' command line
   * parameter given to the kernel. So reserving memory from low to high
@@ -21,25 +18,21 @@ index 834f1cd..10ab1e7 100644
 + * the DTB leaves rest of the free RAM to the initrd starting at 0x04800000.
   * Even with the smallest possible CPU-GPU memory split of the CPU getting
 - * only 64M, the remaining 25M starting at 0x02700000 should allow quite
-- * large initrds before they start colliding with U-Boot.
-+ * only 64M, the remaining 8M starting at 0x04800000 should allow reasonably
-+ * sized initrds before they start colliding with U-Boot.
++ * only 64M, the remaining 25M starting at 0x04800000 should allow quite
+  * large initrds before they start colliding with U-Boot.
   */
  #define ENV_MEM_LAYOUT_SETTINGS \
- 	"fdt_high=" FDT_HIGH "\0" \
- 	"initrd_high=" INITRD_HIGH "\0" \
- 	"kernel_addr_r=0x00080000\0" \
--	"scriptaddr=0x02400000\0" \
--	"pxefile_addr_r=0x02500000\0" \
--	"fdt_addr_r=0x02600000\0" \
--	"ramdisk_addr_r=0x02700000\0"
-+	"scriptaddr=0x04500000\0" \
-+	"pxefile_addr_r=0x04600000\0" \
-+	"fdt_addr_r=0x04700000\0" \
-+	"ramdisk_addr_r=0x04800000\0"
+        "fdt_high=" FDT_HIGH "\0" \
+        "initrd_high=" INITRD_HIGH "\0" \
+        "kernel_addr_r=0x00080000\0" \
+-       "scriptaddr=0x02400000\0" \
+-       "pxefile_addr_r=0x02500000\0" \
+-       "fdt_addr_r=0x02600000\0" \
+-       "ramdisk_addr_r=0x02700000\0"
++       "scriptaddr=0x04500000\0" \
++       "pxefile_addr_r=0x04600000\0" \
++       "fdt_addr_r=0x04700000\0" \
++       "ramdisk_addr_r=0x04800000\0"
  
- #if CONFIG_IS_ENABLED(CMD_MMC)
- 	#define BOOT_TARGET_MMC(func) \
--- 
-2.29.2
-
+ #if IS_ENABLED(CONFIG_CMD_MMC)
+        #define BOOT_TARGET_MMC(func) \
\ No newline at end of file
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index f3501cac348a..731b69d38ae8 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -47,8 +47,7 @@ let
     src = if src == null then defaultSrc else src;
 
     patches = [
-      #./0001-configs-rpi-allow-for-bigger-kernels.patch
-
+      ./0001-configs-rpi-allow-for-bigger-kernels.patch
       # Make U-Boot forward some important settings from the firmware-provided FDT. Fixes booting on BCM2711C0 boards.
       # See also: https://github.com/NixOS/nixpkgs/issues/135828
       # Source: https://patchwork.ozlabs.org/project/uboot/patch/20210822143656.289891-1-sjoerd@collabora.com/
