From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] {securebootUboot,uboot}QemuX86: run in 64 bits mode
Date: Sat, 16 Sep 2023 02:07:35 +0000
Message-ID: <255404.patch.b9d8d36e798b@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/b9d8d36e798befd4f075d8511680dd0b911eb297
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know, it's experimental but heh.
---
 pkgs/misc/uboot/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 319094684694..2eb65eda603f 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -458,6 +458,8 @@ in {
       CONFIG_USB_XHCI_HCD=y
       CONFIG_EFI_SECURE_BOOT=y
       CONFIG_CMD_EFIDEBUG=y
+      CONFIG_X86_RUN_64BIT=y
+      CONFIG_SPL_BSS_MAX_SIZE=0x100000
     '';
     extraMeta.platforms = [ "i686-linux" "x86_64-linux" ];
     filesToInstall = [ "u-boot.rom" ];
@@ -476,6 +478,8 @@ in {
       CONFIG_CMD_EFIDEBUG=y
       CONFIG_EFI_VARIABLE_FILE_STORE=y
       CONFIG_CMD_BOOTEFI_BOOTMGR=y
+      CONFIG_X86_RUN_64BIT=y
+      CONFIG_SPL_BSS_MAX_SIZE=0x100000
     '';
     extraMeta.platforms = [ "i686-linux" "x86_64-linux" ];
     filesToInstall = [ "u-boot.rom" ];
