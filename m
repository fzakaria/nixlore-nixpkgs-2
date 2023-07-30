From: "Jake Schurch" <jakeschurch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proxmox-image: add additionalDiskSpace parameter as input to make-disk-image.nix
Date: Sun, 30 Jul 2023 00:50:02 +0000
Message-ID: <246120.patch.f2794786fdd7@nixpkgs.nixlore.dev>
In-Reply-To: <246120@nixpkgs.nixlore.dev>
References: <246120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246120/commits/f2794786fdd79247e2d0b8d92fe670a45d1d7cca
X-GitHub-Login: jakeschurch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/proxmox-image.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index b5d4ecd02683..4d1ee8e6143a 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -94,6 +94,15 @@ with lib;
           Expect guest to have qemu agent running
         '';
       };
+
+      additionalDiskSize = mkOption {
+        type = types.str;
+        default = "512M";
+        description = lib.mdDoc ''
+          Additional disk space to be added to the image.
+          Defaults to 512M (Megabytes), Suffix can also be specified with `G` (gigabyte) or `K` (kilobyte).
+        '';
+      };
     };
     qemuExtraConf = mkOption {
       type = with types; attrsOf (oneOf [ str int ]);
@@ -117,6 +126,14 @@ with lib;
       defaultText = lib.literalExpression ''if config.proxmox.qemuConf.bios == "seabios" then "legacy" else "efi"'';
       example = "hybrid";
     };
+    additionalDiskSpace = mkOption {
+      type = types.str;
+      default = "512M";
+      description = lib.mdDoc ''
+        Additional disk space to be added to the image.
+        Defaults to 512M (Megabytes), Suffix can also be specified with `G` (gigabyte) or `K` (kilobyte).
+        '';
+    };
     filenameSuffix = mkOption {
       type = types.str;
       default = config.proxmox.qemuConf.name;
@@ -168,6 +185,7 @@ with lib;
     system.build.VMA = import ../../lib/make-disk-image.nix {
       name = "proxmox-${cfg.filenameSuffix}";
       inherit partitionTableType;
+      additionalSpace = config.proxmox.additionalDiskSpace;
       postVM = let
         # Build qemu with PVE's patch that adds support for the VMA format
         vma = (pkgs.qemu_kvm.override {
