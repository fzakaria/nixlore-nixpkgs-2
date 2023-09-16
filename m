From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] {secureboot}UbootQemuX8664: enable all booting methods
Date: Sat, 16 Sep 2023 02:07:38 +0000
Message-ID: <255404.patch.b9fc6158f0f8@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/b9fc6158f0f8245a5867e327e2a2ebf8e0585656
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index ce91089608e4..829b29bf22c9 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -475,6 +475,11 @@ in {
       CONFIG_USB_XHCI_HCD=y
       CONFIG_EFI_SECURE_BOOT=y
       CONFIG_CMD_EFIDEBUG=y
+      CONFIG_BOOTSTD_FULL=y
+      CONFIG_BOOTMETH_GLOBAL=y
+      CONFIG_BOOTSTD_BOOTCOMMAND=y
+      CONFIG_BOOTMETH_EXTLINUX=y
+      CONFIG_BOOTMETH_DISTRO=y
     '';
     extraMeta.platforms = [ "x86_64-linux" ];
     filesToInstall = [ "u-boot.rom" ];
@@ -491,6 +496,11 @@ in {
       CONFIG_EFI_SECURE_BOOT=y
       CONFIG_CMD_EFIDEBUG=y
       CONFIG_EFI_VARIABLE_FILE_STORE=y
+      CONFIG_BOOTSTD_FULL=y
+      CONFIG_BOOTMETH_GLOBAL=y
+      CONFIG_BOOTSTD_BOOTCOMMAND=y
+      CONFIG_BOOTMETH_EXTLINUX=y
+      CONFIG_BOOTMETH_DISTRO=y
     '';
     extraMeta.platforms = [ "x86_64-linux" ];
     filesToInstall = [ "u-boot.rom" ];
