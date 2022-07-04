From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/57] nixos/testing/matrix: Add 0-cost extend to result
Date: Mon, 04 Jul 2022 02:12:58 +0000
Message-ID: <180071.patch.d7682b90d57e@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/d7682b90d57e2c1a11cb4df11f07e67aaa16176b
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/matrix.nix | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index fce5723a6c8b..9b740e293fe1 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -1,6 +1,11 @@
 { config, lib, extendModules, ... }:
 let
   inherit (lib) mkOption types;
+
+  extendModule = module: extendModules { modules = [ module ]; };
+
+  extend = module: (extendModule module).config.result;
+
   inMatrixModule = choiceName: {
     config = {
       _matrixAttrsDone.${choiceName} = {};
@@ -55,7 +60,7 @@ let
         '';
       };
       value = mkOption {
-        type = types.lazyAttrsOf (extendModules { modules = [ (inMatrixModule choice.name) ]; }).type;
+        type = types.lazyAttrsOf (extendModule (inMatrixModule choice.name)).type;
       };
     };
   };
@@ -124,8 +129,28 @@ in
       nextChoice = (lib.head sortedEnable).name;
     in
       if sortedEnable == []
-      then config.run
+      then
+        {
+          # Make a fixed selection of `run` attributes, so we can return
+          # a result attrset spine (names + thunks) without evaluating
+          # anything heavy.
+          # This makes `extend` next to 0-cost.
+          inherit (config.run)
+            outputs
+            out
+            outPath
+            outputName
+            drvPath
+            meta
+            name
+            system
+            type
+            ;
+
+          inherit extend;
+        } // config.passthru
       else lib.recurseIntoAttrs (
+        { inherit extend; } //
         lib.mapAttrs' (k: v: lib.nameValuePair "${nextChoice}-${k}" v.result) config.matrix.${nextChoice}.value
       );
   };
