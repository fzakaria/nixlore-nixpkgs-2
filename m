From: "ilian" <ilian@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxos/qemu-vm: add option to share test dirs
Date: Wed, 22 Dec 2021 09:54:03 +0000
Message-ID: <151725.patch.2e1bdfd2d75d@nixpkgs.nixlore.dev>
In-Reply-To: <151725@nixpkgs.nixlore.dev>
References: <151725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151725/commits/2e1bdfd2d75d5ba0e0062cfb6879ec52f84967ff
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index fa3e25afb03e..b830fe270022 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -128,8 +128,11 @@ let
         ${qemu}/bin/qemu-img create -f qcow2 -F qcow2 -b ${storeImage}/nixos.qcow2 "$TMPDIR"/store.img
       ''}
 
-      # Create a directory for exchanging data with the VM.
-      mkdir -p "$TMPDIR/xchg"
+      ${lib.optionalString cfg.shareTestDirectories
+      ''
+        # Create a directory for exchanging data with the VM.
+        mkdir -p "$TMPDIR/xchg"
+      ''}
 
       ${lib.optionalString cfg.useBootLoader
       ''
@@ -419,6 +422,17 @@ in
           '';
       };
 
+    virtualisation.shareTestDirectories =
+      mkOption {
+        type = types.bool;
+        default = true;
+        description =
+          ''
+            Whether to share the directories /tmp/xchg and /tmp/shared that are
+            used by the NixOS testing infrastructure.
+          '';
+      };
+
     virtualisation.additionalPaths =
       mkOption {
         type = types.listOf types.path;
@@ -807,11 +821,11 @@ in
         source = builtins.storeDir;
         target = "/nix/store";
       };
-      xchg = {
+      xchg = mkIf cfg.shareTestDirectories {
         source = ''"$TMPDIR"/xchg'';
         target = "/tmp/xchg";
       };
-      shared = {
+      shared = mkIf cfg.shareTestDirectories {
         source = ''"''${SHARED_DIR:-$TMPDIR/xchg}"'';
         target = "/tmp/shared";
       };
