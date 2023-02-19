From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] lib.extendDerivation: Allow derivationStrict-style simple outputs
Date: Sun, 19 Feb 2023 23:30:53 +0000
Message-ID: <217243.patch.db2571bbc9da@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/db2571bbc9da8634d6dd141820d1e40c9e8e106c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index cb3a4b561151..20fea784fe32 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -1,5 +1,10 @@
 { lib }:
-
+let
+  inherit (lib)
+    isAttrs
+    isString
+    ;
+in
 rec {
 
 
@@ -209,10 +214,23 @@ rec {
       outputToAttrListElement = outputName:
         { name = outputName;
           value = commonAttrs // {
-            inherit (drv.${outputName}) type outputName;
+            type = drv.${outputName}.type or "derivation";
+            inherit outputName;
             outputSpecified = true;
-            drvPath = assert condition; drv.${outputName}.drvPath;
-            outPath = assert condition; drv.${outputName}.outPath;
+            drvPath = assert condition;
+              if isAttrs drv.${outputName}
+              then
+                drv.${outputName}.drvPath
+              else
+                assert isString drv.${outputName};
+                drv.${outputName};
+            outPath = assert condition;
+              if isAttrs drv.${outputName}
+              then
+                drv.${outputName}.outPath
+              else
+                assert isString drv.${outputName};
+                drv.${outputName};
           } //
             # TODO: give the derivation control over the outputs.
             #       `overrideAttrs` may not be the only attribute that needs
