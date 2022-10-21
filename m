From: "Robert Kovacsics" <robert.kovacsics@cambridgeconsultants.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netboot: Allow squashfs compression to be customizable
Date: Fri, 21 Oct 2022 23:09:24 +0000
Message-ID: <197132.patch.82adbac9e37c@nixpkgs.nixlore.dev>
In-Reply-To: <197132@nixpkgs.nixlore.dev>
References: <197132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197132/commits/82adbac9e37c682959025e11c65e3d687181d857
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/netboot/netboot.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
index 03bb529cd851..71ed3556337a 100644
--- a/nixos/modules/installer/netboot/netboot.nix
+++ b/nixos/modules/installer/netboot/netboot.nix
@@ -8,7 +8,7 @@ with lib;
 {
   options = {
 
-    netboot.storeContents = mkOption {
+    netboot.store.contents = mkOption {
       example = literalExpression "[ pkgs.stdenv ]";
       description = lib.mdDoc ''
         This option lists additional derivations to be included in the
@@ -16,8 +16,20 @@ with lib;
       '';
     };
 
+    netboot.store.compression = mkOption {
+      default = "xz -Xdict-size 100%";
+      example = "zstd -Xcompression-level 6";
+      description = lib.mdDoc ''
+        Compression for the Nix store squashfs
+      '';
+    };
+
   };
 
+  imports = [
+    (mkRenamedOptionModule [ "netboot" "storeContents" ] [ "netboot" "store" "contents" ])
+  ];
+
   config = {
     # Don't build the GRUB menu builder script, since we don't need it
     # here and it causes a cyclic dependency.
@@ -71,12 +83,13 @@ with lib;
 
     # Closures to be copied to the Nix store, namely the init
     # script and the top-level system configuration directory.
-    netboot.storeContents =
+    netboot.store.contents =
       [ config.system.build.toplevel ];
 
     # Create the squashfs image that contains the Nix store.
     system.build.squashfsStore = pkgs.callPackage ../../../lib/make-squashfs.nix {
-      storeContents = config.netboot.storeContents;
+      storeContents = config.netboot.store.contents;
+      comp = config.netboot.store.compression;
     };
 
 
