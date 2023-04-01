From: "Ernad Husremovic" <hernad@bring.out.ba>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation/proxmox-image: fix SIGABRT during image generation, add diskSize parameter
Date: Sat, 01 Apr 2023 22:09:40 +0000
Message-ID: <224282.patch.100b3bdcaf5a@nixpkgs.nixlore.dev>
In-Reply-To: <224282@nixpkgs.nixlore.dev>
References: <224282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224282/commits/100b3bdcaf5a4c8d8a31527f169eb2131e3131ae
X-GitHub-Login: hernad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/virtualisation/proxmox-image.nix  | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 6a4220fd265c..886722cbb7e7 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -128,6 +128,15 @@ with lib;
         any specific VMID.
       '';
     };
+    diskSize = mkOption {
+      type = with types; either (enum [ "auto" ]) int;
+      default = "auto";
+      example = 4096;
+      description = lib.mdDoc ''
+        Size of disk image. Unit is MB.
+      '';
+    };
+
   };
 
   config = let
@@ -140,7 +149,8 @@ with lib;
       ${lib.concatStrings (lib.mapAttrsToList cfgLine properties)}
       #qmdump#map:virtio0:drive-virtio0:local-lvm:raw:
     '';
-    inherit (cfg) partitionTableType;
+    inherit (cfg) partitionTableType diskSize;
+
     supportEfi = partitionTableType == "efi" || partitionTableType == "hybrid";
     supportBios = partitionTableType == "legacy" || partitionTableType == "hybrid" || partitionTableType == "legacy+gpt";
     hasBootPartition = partitionTableType == "efi" || partitionTableType == "hybrid";
@@ -166,7 +176,7 @@ with lib;
     ];
     system.build.VMA = import ../../lib/make-disk-image.nix {
       name = "proxmox-${cfg.filenameSuffix}";
-      inherit partitionTableType;
+      inherit partitionTableType diskSize;
       postVM = let
         # Build qemu with PVE's patch that adds support for the VMA format
         vma = (pkgs.qemu_kvm.override {
@@ -207,11 +217,13 @@ with lib;
         });
       in
       ''
-        ${vma}/bin/vma create "vzdump-qemu-${cfg.filenameSuffix}.vma" \
+        ${vma}/bin/vma create "$out/vzdump-qemu-${cfg.filenameSuffix}.vma" \
           -c ${cfgFile "qemu-server.conf" (cfg.qemuConf // cfg.qemuExtraConf)}/qemu-server.conf drive-virtio0=$diskImage
+        ${vma}/bin/vma list "$out/vzdump-qemu-${cfg.filenameSuffix}.vma"
+
         rm $diskImage
-        ${pkgs.zstd}/bin/zstd "vzdump-qemu-${cfg.filenameSuffix}.vma"
-        mv "vzdump-qemu-${cfg.filenameSuffix}.vma.zst" $out/
+        ${pkgs.zstd}/bin/zstd "$out/vzdump-qemu-${cfg.filenameSuffix}.vma"
+        rm "$out/vzdump-qemu-${cfg.filenameSuffix}.vma"
 
         mkdir -p $out/nix-support
         echo "file vma $out/vzdump-qemu-${cfg.filenameSuffix}.vma.zst" >> $out/nix-support/hydra-build-products
