From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] nixos/virtualisation/qemu-vm: support EFI variable seeds for U-Boot
Date: Sat, 16 Sep 2023 02:07:33 +0000
Message-ID: <255404.patch.3ab8ff74c324@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/3ab8ff74c3246c7c1780ca5f5a74510fbde28719
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass up an EFI variable seed for U-Boot via `buildUBoot`.
---
 nixos/modules/virtualisation/qemu-vm.nix | 29 ++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index e8b436629e60..3dc376c12f83 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -898,7 +898,21 @@ in
           lib.mdDoc ''
             Firmware binary for U-Boot, defaults to the name declared by the package.
             '';
-      };
+        };
+
+        efiVariableSeed = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          example = "./uefivar.bin";
+          description =
+            lib.mdDoc ''
+              This is a seed variable file for UEFI variables loaded by U-Boot.
+              This can be used to bootstrap Secure Boot keys for example.
+
+              The format is a U-Boot specific one which can be assembled via
+              U-Boot tools' efivar.py tool.
+            '';
+        };
     };
 
     virtualisation.useDefaultFilesystems =
@@ -1145,9 +1159,16 @@ in
       (mkIf (cfg.bios != null) [
         "-bios ${cfg.bios}/bios.bin"
       ])
-      (mkIf (cfg.firmware == "uboot") [
-        "-bios ${cfg.uboot.package}/${cfg.uboot.firmware}"
-      ])
+      (mkIf (cfg.firmware == "uboot") (
+        let
+          ubootPackage = if cfg.uboot.efiVariableSeed != null then cfg.uboot.package.override {
+            inherit (cfg.uboot) efiVariableSeed;
+          } else cfg.uboot.package;
+        in
+        [
+        "-bios ${ubootPackage}/${cfg.uboot.firmware}"
+        ]
+      ))
       (mkIf (!cfg.graphics) [
         "-nographic"
       ])
