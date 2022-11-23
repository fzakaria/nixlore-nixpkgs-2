From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] bootspec: add extension field, EFI enable option
Date: Wed, 23 Nov 2022 10:58:29 +0000
Message-ID: <202497.patch.9ef93fdb8555@nixpkgs.nixlore.dev>
In-Reply-To: <202497@nixpkgs.nixlore.dev>
References: <202497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202497/commits/9ef93fdb85556f011d6a744d15d45ded493e2594
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/bootspec.nix | 6 ++++++
 nixos/modules/system/boot/loader/efi.nix     | 5 +++++
 2 files changed, 11 insertions(+)

diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index b11dc37521ca..27aa3ddd6ec3 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -19,6 +19,12 @@ let
               initrd = "${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}";
               initrdSecrets = "${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets";
               label = "NixOS ${config.system.nixos.codeName} ${config.system.nixos.label} (Linux ${config.boot.kernelPackages.kernel.modDirVersion})";
+
+              extension = if config.boot.loader.efi.enable then {
+                esp = config.boot.loader.efi.efiSysMountPoint;
+                bootctl = "${config.systemd.package}/bin/bootctl";
+                osRelease = config.environment.etc."os-release".path;
+              } else {};
             });
 
       generator =
diff --git a/nixos/modules/system/boot/loader/efi.nix b/nixos/modules/system/boot/loader/efi.nix
index 2661f362249d..3ae83af16dfc 100644
--- a/nixos/modules/system/boot/loader/efi.nix
+++ b/nixos/modules/system/boot/loader/efi.nix
@@ -4,6 +4,11 @@ with lib;
 
 {
   options.boot.loader.efi = {
+    enable = mkOption {
+      default = false;
+      type = types.bool;
+      description = lib.mdDoc "Enable UEFI booting";
+    };
 
     canTouchEfiVariables = mkOption {
       default = false;
