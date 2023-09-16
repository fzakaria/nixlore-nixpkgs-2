From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] wip! wip! wip! securebootUbootQemuX86: init
Date: Sat, 16 Sep 2023 02:07:25 +0000
Message-ID: <255404.patch.8ec81778a503@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/8ec81778a503e3a757001609cddb1f86a535fee8
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a secureboot variant of ubootQemuX86 for testing purpose.
---
 pkgs/misc/uboot/default.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 9ac761601270..35c6f643a6d5 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , bc
+, perl
 , bison
 , dtc
 , fetchFromGitHub
@@ -71,6 +72,7 @@ let
       ]))
       swig
       which # for scripts/dtc-version.sh
+      perl # for OID registry built in lib/Makefile
     ];
     depsBuildBuild = [ buildPackages.stdenv.cc ];
 
@@ -441,6 +443,24 @@ in {
     filesToInstall = [ "u-boot.rom" ];
   };
 
+  securebootUbootQemuX86 = buildUBoot {
+    defconfig = "qemu-x86_defconfig";
+    extraConfig = ''
+      CONFIG_USB_UHCI_HCD=y
+      CONFIG_USB_EHCI_HCD=y
+      CONFIG_USB_EHCI_GENERIC=y
+      CONFIG_USB_XHCI_HCD=y
+      CONFIG_FIT_SIGNATURE=y
+      CONFIG_EFI_SECURE_BOOT=y
+      CONFIG_CMD_EFIDEBUG=y
+      CONFIG_EFI_VARIABLE_FILE_STORE=y
+      CONFIG_CMD_BOOTEFI_BOOTMGR=y
+    '';
+    extraMeta.platforms = [ "i686-linux" "x86_64-linux" ];
+    filesToInstall = [ "u-boot.rom" ];
+    passthru.firmware = "u-boot.rom";
+  };
+
   ubootRaspberryPi = buildUBoot {
     defconfig = "rpi_defconfig";
     extraMeta.platforms = ["armv6l-linux"];
