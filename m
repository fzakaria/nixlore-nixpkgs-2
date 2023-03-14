From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos: switch remaining eval-config.nix to `evalSystemConfiguration`
Date: Tue, 14 Mar 2023 03:48:54 +0000
Message-ID: <221109.patch.d31dfbfd13ce@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109/commits/d31dfbfd13ce65294f1ceb015147ba5d03b8bedf
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note how the `nix-build` route in create-gce.sh is being simplified
---
 nixos/default.nix                                      |  8 +++++---
 nixos/lib/make-options-doc/default.nix                 | 10 +++++-----
 nixos/maintainers/option-usages.nix                    |  3 ++-
 .../scripts/azure-new/examples/basic/image.nix         |  4 ++--
 nixos/maintainers/scripts/gce/create-gce.sh            |  4 ++--
 nixos/modules/virtualisation/nixos-containers.nix      |  3 ++-
 6 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/nixos/default.nix b/nixos/default.nix
index 6beb4cd3a7df..7a4cca047f03 100644
--- a/nixos/default.nix
+++ b/nixos/default.nix
@@ -4,9 +4,11 @@
 
 let
 
-  eval = import ./lib/eval-config.nix {
-    inherit system;
-    modules = [ configuration ];
+  eval = (import ./lib {}).evalSystemConfiguration {
+    modules = [
+      { nixpkgs = {inherit system;}; }
+      configuration
+    ];
   };
 
 in
diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index a2385582a014..672871facaee 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -2,14 +2,14 @@
 
    Minimal example:
 
-    { pkgs,  }:
+    { pkgs, lib }:
 
     let
-      eval = import (pkgs.path + "/nixos/lib/eval-config.nix") {
-        baseModules = [
-          ../module.nix
+      # TODO (during review): shouldn't this be the minimal eval?!?
+      eval = (import (pkgs.path + "/nixos/lib") {}).evalSystemConfiguration {
+        modules = [
+          { _modules.args.baseModules = lib.mkForce [ ../module.nix ];
         ];
-        modules = [];
       };
     in pkgs.nixosOptionsDoc {
       options = eval.options;
diff --git a/nixos/maintainers/option-usages.nix b/nixos/maintainers/option-usages.nix
index 11247666ecda..9bd33ea10f4b 100644
--- a/nixos/maintainers/option-usages.nix
+++ b/nixos/maintainers/option-usages.nix
@@ -43,12 +43,13 @@
 # tested option result.
 
 with import ../../lib;
+with import ../lib {};
 
 let
 
   evalFun = {
     specialArgs ? {}
-  }: import ../lib/eval-config.nix {
+  }: evalSystemConfiguration {
        modules = [ configuration ];
        inherit specialArgs;
      };
diff --git a/nixos/maintainers/scripts/azure-new/examples/basic/image.nix b/nixos/maintainers/scripts/azure-new/examples/basic/image.nix
index 310eba3621a6..1cb59d740d76 100644
--- a/nixos/maintainers/scripts/azure-new/examples/basic/image.nix
+++ b/nixos/maintainers/scripts/azure-new/examples/basic/image.nix
@@ -1,8 +1,8 @@
 let
   pkgs = (import ../../../../../../default.nix {});
-  machine = import (pkgs.path + "/nixos/lib/eval-config.nix") {
-    system = "x86_64-linux";
+  machine = (import (pkgs.path + "/nixos/lib") {}).evalSystemConfiguration {
     modules = [
+      { nixpkgs.system = "x86_64-linux"; }
       ({config, ...}: { imports = [ ./system.nix ]; })
     ];
   };
diff --git a/nixos/maintainers/scripts/gce/create-gce.sh b/nixos/maintainers/scripts/gce/create-gce.sh
index 0eec4d041108..f4a0836bf43f 100755
--- a/nixos/maintainers/scripts/gce/create-gce.sh
+++ b/nixos/maintainers/scripts/gce/create-gce.sh
@@ -7,9 +7,9 @@ BUCKET_NAME="${BUCKET_NAME:-nixos-cloud-images}"
 TIMESTAMP="$(date +%Y%m%d%H%M)"
 export TIMESTAMP
 
-nix-build '<nixpkgs/nixos/lib/eval-config.nix>' \
+nix-build '<nixpkgs/nixos>' \
    -A config.system.build.googleComputeImage \
-   --arg modules "[ <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix> ]" \
+   --arg configuration "<nixpkgs/nixos/modules/virtualisation/google-compute-image.nix>" \
    --argstr system x86_64-linux \
    -o gce \
    -j 10
diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 669981da5974..366b7a2d26f4 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -482,7 +482,8 @@ in
               '';
               type = lib.mkOptionType {
                 name = "Toplevel NixOS config";
-                merge = loc: defs: (import "${toString config.nixpkgs}/nixos/lib/eval-config.nix" {
+                # TODO (during review): clarify whether `lib` be extended with nixos-lib - remove this comment
+                merge = loc: defs: ((import "${toString config.nixpkgs}/nixos/lib" {}).evalSystemConfiguration {
                   modules =
                     let
                       extraConfig = { options, ... }: {
