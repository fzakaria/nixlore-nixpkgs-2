From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netboot: use initialRamdisk and prepend the nix store squashfs
Date: Fri, 28 Apr 2023 22:35:06 +0000
Message-ID: <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
In-Reply-To: <228810@nixpkgs.nixlore.dev>
References: <228810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228810/commits/0450560eb273c141f724758099533654988fae11
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, we had `netbootRamdisk` pointing to the "final ramdisk", but
that's somewhat wrong, we have no way to say "this is the good ramdisk
to use for boot" purpose across nixpkgs.

Moreover, we use bootStage2 rather than the whole top level for the
store contents, that's because we have to break the infrec loop.

We do not need stage 1 stuff at that moment, breaking the loop
correctly.

Therefore, we just deprecate it, prepend to the existing netboot, making
us more compatible with systemd stage 1 for example.
---
 nixos/modules/installer/netboot/netboot.nix | 35 +++++++++++----------
 nixos/release.nix                           |  4 +--
 nixos/tests/boot.nix                        |  2 +-
 3 files changed, 22 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index 03bb529cd851..efedffe0c13e 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -19,6 +19,8 @@ with lib;
   };
 
   config = {
+    system.build.netbootRamdisk = lib.warn "`system.build.netbootRamdisk` was a special initrd for netbooting, it is not necessary to use it as `system.build.initialRamdisk` contains everything you need now and is standard across nixpkgs.";
+
     # Don't build the GRUB menu builder script, since we don't need it
     # here and it causes a cyclic dependency.
     boot.loader.grub.enable = false;
@@ -72,32 +74,33 @@ with lib;
     # Closures to be copied to the Nix store, namely the init
     # script and the top-level system configuration directory.
     netboot.storeContents =
-      [ config.system.build.toplevel ];
+      [ config.system.build.bootStage2 ];
 
     # Create the squashfs image that contains the Nix store.
     system.build.squashfsStore = pkgs.callPackage ../../../lib/make-squashfs.nix {
       storeContents = config.netboot.storeContents;
     };
 
-
-    # Create the initrd
-    system.build.netbootRamdisk = pkgs.makeInitrdNG {
-      inherit (config.boot.initrd) compressor;
-      prepend = [ "${config.system.build.initialRamdisk}/initrd" ];
-
-      contents =
-        [ { object = config.system.build.squashfsStore;
-            symlink = "/nix-store.squashfs";
-          }
-        ];
-    };
+    # Append the store to the initrd
+    boot.initrd.prepend =
+    let
+      # We do not compress the squashfs, it's already compressed.
+      nixStoreCpio = pkgs.makeInitrdNG {
+        contents =
+          [ { object = config.system.build.squashfsStore;
+              symlink = "/nix-store.squashfs";
+            }
+          ];
+        };
+    in
+      [ "${nixStoreCpio}/initrd" ];
 
     system.build.netbootIpxeScript = pkgs.writeTextDir "netboot.ipxe" ''
       #!ipxe
       # Use the cmdline variable to allow the user to specify custom kernel params
       # when chainloading this script from other iPXE scripts like netboot.xyz
-      kernel ${pkgs.stdenv.hostPlatform.linux-kernel.target} init=${config.system.build.toplevel}/init initrd=initrd ${toString config.boot.kernelParams} ''${cmdline}
-      initrd initrd
+      kernel ${pkgs.stdenv.hostPlatform.linux-kernel.target} init=${config.system.build.toplevel}/init initrd=${config.system.boot.loader.initrdFile} ${toString config.boot.kernelParams} ''${cmdline}
+      initrd ${config.system.boot.loader.initrdFile}
       boot
     '';
 
@@ -120,7 +123,7 @@ with lib;
     system.build.kexecTree = pkgs.linkFarm "kexec-tree" [
       {
         name = "initrd.gz";
-        path = "${config.system.build.netbootRamdisk}/initrd";
+        path = "${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}";
       }
       {
         name = "bzImage";
diff --git a/nixos/release.nix b/nixos/release.nix
index 78a74af41242..cbb6bcaaf086 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -123,14 +123,14 @@ let
       pkgs.symlinkJoin {
         name = "netboot";
         paths = [
-          build.netbootRamdisk
+          build.initialRamdisk
           build.kernel
           build.netbootIpxeScript
         ];
         postBuild = ''
           mkdir -p $out/nix-support
           echo "file ${kernelTarget} ${build.kernel}/${kernelTarget}" >> $out/nix-support/hydra-build-products
-          echo "file initrd ${build.netbootRamdisk}/initrd" >> $out/nix-support/hydra-build-products
+          echo "file initrd ${build.initialRamdisk}/initrd" >> $out/nix-support/hydra-build-products
           echo "file ipxe ${build.netbootIpxeScript}/netboot.ipxe" >> $out/nix-support/hydra-build-products
         '';
         preferLocalBuild = true;
diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
index ec2a9f6527c9..60fd367b99cf 100644
--- a/nixos/tests/boot.nix
+++ b/nixos/tests/boot.nix
@@ -68,7 +68,7 @@ let
       ipxeBootDir = pkgs.symlinkJoin {
         name = "ipxeBootDir";
         paths = [
-          config.system.build.netbootRamdisk
+          config.system.build.initialRamdisk
           config.system.build.kernel
           config.system.build.netbootIpxeScript
         ];
