From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/customisation.nix: generalize extendDerivation
Date: Sat, 28 Jan 2023 07:30:23 +0000
Message-ID: <213096.patch.8f3576eac211@nixpkgs.nixlore.dev>
In-Reply-To: <213096@nixpkgs.nixlore.dev>
References: <213096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213096/commits/8f3576eac211b17094fb5573013415e7f797e61f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the conditions `assert`ed for `drvPath` and `outPath` to
be set individually.
---
 lib/customisation.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 101c9e62b9e6..03021e428f23 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -199,7 +199,7 @@ rec {
 
   /* Add attributes to each output of a derivation without changing
      the derivation itself and check a given condition when evaluating. */
-  extendDerivation = condition: passthru: drv:
+  extendDerivation' = { conditionDrvPath, conditionOutPath }: passthru: drv:
     let
       outputs = drv.outputs or [ "out" ];
 
@@ -211,17 +211,24 @@ rec {
           value = commonAttrs // {
             inherit (drv.${outputName}) type outputName;
             outputSpecified = true;
-            drvPath = assert condition; drv.${outputName}.drvPath;
-            outPath = assert condition; drv.${outputName}.outPath;
+            drvPath = assert conditionDrvPath; drv.${outputName}.drvPath;
+            outPath = assert conditionOutPath; drv.${outputName}.outPath;
           };
         };
 
       outputsList = map outputToAttrListElement outputs;
     in commonAttrs // {
-      drvPath = assert condition; drv.drvPath;
-      outPath = assert condition; drv.outPath;
+      drvPath = assert conditionDrvPath; drv.drvPath;
+      outPath = assert conditionOutPath; drv.outPath;
     };
 
+  /* extendDerivation' with the same condition for both outPath and drvPath */
+  extendDerivation = condition: passthru: drv:
+    extendDerivation' {
+      conditionDrvPath = condition;
+      conditionOutPath = condition;
+    } passthru drv;
+
   /* Strip a derivation of all non-essential attributes, returning
      only those needed by hydra-eval-jobs. Also strictly evaluate the
      result to ensure that there are no thunks kept alive to prevent
