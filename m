From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/35] nixos/testing/matrix: Add 0-cost extend to result
Date: Mon, 06 Jun 2022 14:16:58 +0000
Message-ID: <176557.patch.4415d0f986fa@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/4415d0f986fa39226493b71a6bf4a960412817f3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/matrix.nix | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 0edb7ffe01b3..9b740e293fe1 100644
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
-      then config.test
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
