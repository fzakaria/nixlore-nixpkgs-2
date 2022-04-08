From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] openstack-image-zfs: build a single-image ZFS root
Date: Fri, 08 Apr 2022 17:22:10 +0000
Message-ID: <167902.patch.9e3dab7d2e2f@nixpkgs.nixlore.dev>
In-Reply-To: <167902@nixpkgs.nixlore.dev>
References: <167902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167902/commits/9e3dab7d2e2f7e08baa65dfec78e27343608bdbd
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/openstack/openstack-image-zfs.nix   | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
index 714b24a9e046..b18b3265283f 100644
--- a/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
+++ b/nixos/maintainers/scripts/openstack/openstack-image-zfs.nix
@@ -48,15 +48,7 @@ in
       };
     };
 
-    system.build.openstackImage' = import ../../../lib/make-disk-image.nix {
-      inherit lib config copyChannel;
-      additionalSpace = "1024M";
-      pkgs = import ../../../.. { inherit (pkgs) system; }; # ensure we use the regular qemu-kvm package
-      format = "qcow2";
-
-    };
-
-    system.build.openstackImage = import ../../../lib/make-zfs-image.nix {
+    system.build.openstackImage = import ../../../lib/make-single-disk-zfs-image.nix {
       inherit lib config;
       inherit (cfg) contents format name;
       pkgs = import ../../../.. { inherit (pkgs) system; }; # ensure we use the regular qemu-kvm package
@@ -84,28 +76,21 @@ in
          extension=''${rootDiskImage##*.}
          friendlyName=$out/${cfg.name}
          rootDisk="$friendlyName.root.$extension"
-         bootDisk="$friendlyName.boot.$extension"
          mv "$rootDiskImage" "$rootDisk"
-         mv "$bootDiskImage" "$bootDisk"
 
          mkdir -p $out/nix-support
-         echo "file ${cfg.format} $bootDisk" >> $out/nix-support/hydra-build-products
          echo "file ${cfg.format} $rootDisk" >> $out/nix-support/hydra-build-products
 
         ${pkgs.jq}/bin/jq -n \
           --arg system_label ${lib.escapeShellArg config.system.nixos.label} \
           --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
           --arg root_logical_bytes "$(${pkgs.qemu}/bin/qemu-img info --output json "$rootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
-          --arg boot_logical_bytes "$(${pkgs.qemu}/bin/qemu-img info --output json "$bootDisk" | ${pkgs.jq}/bin/jq '."virtual-size"')" \
           --arg boot_mode "${imageBootMode}" \
           --arg root "$rootDisk" \
-          --arg boot "$bootDisk" \
          '{}
            | .label = $system_label
            | .boot_mode = $boot_mode
            | .system = $system
-           | .disks.boot.logical_bytes = $boot_logical_bytes
-           | .disks.boot.file = $boot
            | .disks.root.logical_bytes = $root_logical_bytes
            | .disks.root.file = $root
            ' > $out/nix-support/image-info.json
