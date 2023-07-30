From: "Jake Schurch" <jakeschurch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] respond to pr feedback
Date: Sun, 30 Jul 2023 00:50:04 +0000
Message-ID: <246120.patch.a4797351620f@nixpkgs.nixlore.dev>
In-Reply-To: <246120@nixpkgs.nixlore.dev>
References: <246120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246120/commits/a4797351620f3bf45c234a886b8ef413cd3e8c36
X-GitHub-Login: jakeschurch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jake Schurch <jakeschurch@gmail.com>
---
 nixos/modules/virtualisation/proxmox-image.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 2685660fc922..946bf14ebf7f 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -94,15 +94,6 @@ with lib;
           Expect guest to have qemu agent running
         '';
       };
-
-      additionalDiskSize = lib.mkOption {
-        type = lib.types.str;
-        default = "512M";
-        description = lib.mdDoc ''
-          Additional disk space to be added to the image.
-          Defaults to 512M (Megabytes), Suffix can also be specified with `G` (gigabyte) or `K` (kilobyte).
-        '';
-      };
     };
     qemuExtraConf = mkOption {
       type = with types; attrsOf (oneOf [ str int ]);
@@ -126,7 +117,7 @@ with lib;
       defaultText = lib.literalExpression ''if config.proxmox.qemuConf.bios == "seabios" then "legacy" else "efi"'';
       example = "hybrid";
     };
-    additionalDiskSpace = mkOption {
+    additionalSpace = mkOption {
       type = types.str;
       default = "512M";
       description = lib.mdDoc ''
@@ -184,8 +175,7 @@ with lib;
     ];
     system.build.VMA = import ../../lib/make-disk-image.nix {
       name = "proxmox-${cfg.filenameSuffix}";
-      inherit partitionTableType;
-      additionalSpace = config.proxmox.additionalDiskSpace;
+      inherit (cfg) partitionTableType additionalSpace;
       postVM = let
         # Build qemu with PVE's patch that adds support for the VMA format
         vma = (pkgs.qemu_kvm.override {
