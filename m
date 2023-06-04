From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] azure: Add disk aligment check and reference to vhd image creation
Date: Sun, 04 Jun 2023 08:48:24 +0000
Message-ID: <235902.patch.867428014d08@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/867428014d08a2bbf0dee8ca8bc46b7737f2669f
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-image.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index 1b0840a6c9a9..be5f075b2f12 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -20,7 +20,19 @@ in
   config = {
     system.build.azureImage = import ../../lib/make-disk-image.nix {
       name = "azure-image";
+
+      # VHD images on Azure [1] must have virtual size aligned to 1MiB.
+      # We check image alignment and convert raw image to fixed size vhd image
       postVM = ''
+        size=$(${pkgs.vmTools.qemu}/bin/qemu-img info -f raw --output json $diskImage | ${pkgs.jq}/bin/jq '."virtual-size"')
+
+        echo "Check that image size is aligned to 1MiB (1024x1024)"
+        if (( size % (1024*1024) )); then
+          echo "ERROR: Image size have to be aligned to 1 MiB (1024x1024 bytes)"
+          exit 1
+        fi
+
+        echo "Convert raw image to vhd image"
         ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/disk.vhd
         rm $diskImage
       '';
@@ -74,3 +86,8 @@ in
     };
   };
 }
+
+/*
+REFERENCES
+  1. https://docs.microsoft.com/en-us/azure/virtual-machines/linux/create-upload-generic#resizing-vhds
+*/
\ No newline at end of file
