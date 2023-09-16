From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_12/14]_secureUbootQemuX86_=E2=86=92_secureUBootQemuX8664?= =?utf-8?q?,_ubootQemuX8664:_init?=
Date: Sat, 16 Sep 2023 02:07:36 +0000
Message-ID: <255404.patch.f2e808dccf91@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/f2e808dccf915d61165b7db5894086c7ddfee69d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was in 32 bits all that time…
---
 pkgs/misc/uboot/default.nix     | 25 ++++++++++++++++++-------
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 2eb65eda603f..ce91089608e4 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -466,22 +466,33 @@ in {
     passthru.firmware = "u-boot.rom";
   };
 
-  securebootUbootQemuX86 = buildUBoot {
-    defconfig = "qemu-x86_defconfig";
+  ubootQemuX8664 = buildUBoot {
+    defconfig = "qemu-x86_64_defconfig";
+    extraConfig = ''
+      CONFIG_USB_UHCI_HCD=y
+      CONFIG_USB_EHCI_HCD=y
+      CONFIG_USB_EHCI_GENERIC=y
+      CONFIG_USB_XHCI_HCD=y
+      CONFIG_EFI_SECURE_BOOT=y
+      CONFIG_CMD_EFIDEBUG=y
+    '';
+    extraMeta.platforms = [ "x86_64-linux" ];
+    filesToInstall = [ "u-boot.rom" ];
+    passthru.firmware = "u-boot.rom";
+  };
+
+  securebootUbootQemuX8664 = buildUBoot {
+    defconfig = "qemu-x86_64_defconfig";
     extraConfig = ''
       CONFIG_USB_UHCI_HCD=y
       CONFIG_USB_EHCI_HCD=y
       CONFIG_USB_EHCI_GENERIC=y
       CONFIG_USB_XHCI_HCD=y
-      CONFIG_FIT_SIGNATURE=y
       CONFIG_EFI_SECURE_BOOT=y
       CONFIG_CMD_EFIDEBUG=y
       CONFIG_EFI_VARIABLE_FILE_STORE=y
-      CONFIG_CMD_BOOTEFI_BOOTMGR=y
-      CONFIG_X86_RUN_64BIT=y
-      CONFIG_SPL_BSS_MAX_SIZE=0x100000
     '';
-    extraMeta.platforms = [ "i686-linux" "x86_64-linux" ];
+    extraMeta.platforms = [ "x86_64-linux" ];
     filesToInstall = [ "u-boot.rom" ];
     passthru.firmware = "u-boot.rom";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bff23916e78..1423333b10d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29106,6 +29106,8 @@ with pkgs;
     ubootQemuArm
     ubootQemuRiscv64Smode
     ubootQemuX86
+    ubootQemuX8664
+    securebootUbootQemuX8664
     ubootRaspberryPi
     ubootRaspberryPi2
     ubootRaspberryPi3_32bit
