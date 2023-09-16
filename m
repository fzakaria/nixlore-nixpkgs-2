From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] ubootQemuX86: fix initrd loading via label booting
Date: Sat, 16 Sep 2023 02:07:29 +0000
Message-ID: <255404.patch.5b5a3a97504a@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/5b5a3a97504a3e2dcbf64c7f060dcc50f71c2af3
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, U-Boot tried to load 0-long initrds and
forced the kernel into a crash loop because there was no rootfs to load.

We fix this by copying properly the initrd_filesize (see attached patch, sent upstream too).

This fixes the nixos/boot#ubootExtlinux test on x86_64.
---
 nixos/tests/boot.nix                 | 19 ++++++++++++++++---
 pkgs/misc/uboot/default.nix          |  3 +++
 pkgs/misc/uboot/extlinux-zboot.patch | 26 ++++++++++++++++++++++++++
 3 files changed, 45 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/misc/uboot/extlinux-zboot.patch

diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index 8551b0399086..f3ec9c8bd6c1 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -130,11 +130,25 @@ in {
       };
       nodes.machine = { ... }: {
         virtualisation = {
-          firmware = "uboot";
+          useDefaultFilesystems = false;
           diskImage = null;
+          firmware = "uboot";
+          qemu.drives = [{
+            name = "sdcard-root";
+            file = mutableImage;
+            driveExtraOpts.cache = "writeback";
+            driveExtraOpts.werror = "report";
+            deviceExtraOpts.bootindex = "1";
+          }];
           qemu.options = [
-            "-drive file=${mutableImage},if=ide,format=qcow2"
+            "--accel tcg,thread=multi"
           ];
+          fileSystems = {
+            "/" = {
+              device = "/dev/disk/by-label/NIXOS_SD";
+              fsType = "ext4";
+            };
+          };
         };
       };
       testScript = ''
@@ -144,7 +158,6 @@ in {
         if os.system("qemu-img create -f qcow2 -F raw -b ${sdImage} ${mutableImage}") != 0:
             raise RuntimeError("Could not create mutable linked image")
 
-        os.environ['NIX_DISK_IMAGE'] = "${mutableImage}"
         machine.start()
         machine.wait_for_unit("multi-user.target")
         machine.succeed("nix store verify -r --no-trust --option experimental-features nix-command /run/current-system")
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 0c9079214d31..7ead5e8e5ec7 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -50,6 +50,9 @@ let
 
     patches = [
       ./0001-configs-rpi-allow-for-bigger-kernels.patch
+      # https://lists.denx.de/pipermail/u-boot/2023-September/530643.html
+      # Fix zboot with initrds
+      ./extlinux-zboot.patch
     ] ++ extraPatches;
 
     postPatch = ''
diff --git a/pkgs/misc/uboot/extlinux-zboot.patch b/pkgs/misc/uboot/extlinux-zboot.patch
new file mode 100644
index 000000000000..27f7f643bdb6
--- /dev/null
+++ b/pkgs/misc/uboot/extlinux-zboot.patch
@@ -0,0 +1,26 @@
+From e37e55509c7a5ddbcf66b100a6a1c042a7113f98 Mon Sep 17 00:00:00 2001
+From: Raito Bezarius <masterancpp@gmail.com>
+Date: Sat, 16 Sep 2023 14:54:28 +0200
+Subject: [PATCH] boot/pxe-utils: populate initrd_filesize for extlinux boot
+
+Currently, it seems like the initrd_filesize is uninitialized...
+---
+ boot/pxe_utils.c | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/boot/pxe_utils.c b/boot/pxe_utils.c
+index d13c47dd94..fa5e88ab95 100644
+--- a/boot/pxe_utils.c
++++ b/boot/pxe_utils.c
+@@ -556,6 +556,8 @@ static int label_boot(struct pxe_context *ctx, struct pxe_label *label)
+ 		}
+ 
+ 		initrd_addr_str = env_get("ramdisk_addr_r");
++		/* Copy the actual initrd size inside the initrd_filesize */
++		snprintf(initrd_filesize, sizeof(initrd_filesize), "%lx", size);
+ 		size = snprintf(initrd_str, sizeof(initrd_str), "%s:%lx",
+ 				initrd_addr_str, size);
+ 		if (size >= sizeof(initrd_str))
+-- 
+2.42.0
+
