From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] make-derivation.nix: Remove intermediate derivation output wrappers
Date: Sun, 19 Feb 2023 23:30:54 +0000
Message-ID: <217243.patch.3cbfa159bdc4@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/3cbfa159bdc4d4739daad616f8b023245dfbf654
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 30 +++++++++----------------
 1 file changed, 11 insertions(+), 19 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 9f0fe1bb4531..81803f2052e6 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -588,25 +588,17 @@ lib.extendDerivation
     let
       drvAttrs = derivationArg // lib.optionalAttrs envIsExportable checkedEnv;
       strict = builtins.derivationStrict drvAttrs;
-
-      commonAttrs = drvAttrs // (builtins.listToAttrs outputsList) //
-        { all = map (x: x.value) outputsList;
-          inherit drvAttrs;
-        };
-
-      outputToAttrListElement = outputName:
-        { name = outputName;
-          value = commonAttrs // {
-            outPath = builtins.getAttr outputName strict;
-            drvPath = strict.drvPath;
-            type = "derivation";
-            inherit outputName;
-          };
-        };
-
-      outputsList = map outputToAttrListElement outputs;
-
-    in (builtins.head outputsList).value
+      outputs = drvAttrs.outputs or ["out"];
+      outputName = lib.head outputs;
+    in
+      drvAttrs
+      // lib.genAttrs outputs (o: strict.${o})
+      // {
+        type = "derivation";
+        inherit drvAttrs outputName;
+        inherit (strict) drvPath;
+        outPath = strict.${outputName};
+      }
   );
 
 in
