From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/qemu-vm: add virtualisation.bootPartitionSize
Date: Mon, 07 Nov 2022 10:29:14 +0000
Message-ID: <200004.patch.ab6bed62aa2f@nixpkgs.nixlore.dev>
In-Reply-To: <200004@nixpkgs.nixlore.dev>
References: <200004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200004/commits/ab6bed62aa2f09f6273496c7e8cf09e1846dcb89
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index edc6dfdc15ae..9706d5a8bbef 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -211,7 +211,7 @@ let
             ''
               mkdir $out
               diskImage=$out/disk.img
-              ${qemu}/bin/qemu-img create -f qcow2 $diskImage "60M"
+              ${qemu}/bin/qemu-img create -f qcow2 $diskImage "${toString config.virtualisation.bootPartitionSize}M"
               ${if cfg.useEFIBoot then ''
                 efiVars=$out/efi-vars.fd
                 cp ${cfg.efi.variables} $efiVars
@@ -367,6 +367,16 @@ in
           '';
       };
 
+    virtualisation.bootPartitionSize =
+      mkOption {
+        type = types.ints.positive;
+        default = 60;
+        description =
+          lib.mdDoc ''
+            The partition size in megabytes of the boot partition.
+          '';
+      };
+
     virtualisation.emptyDiskImages =
       mkOption {
         type = types.listOf types.ints.positive;
