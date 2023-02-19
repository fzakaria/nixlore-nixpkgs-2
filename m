From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] make-derivation.nix: Inline the call to derivation
Date: Sun, 19 Feb 2023 23:30:52 +0000
Message-ID: <217243.patch.ef06fe8e50cc@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/ef06fe8e50ccc3b3d0077d1066623dfefc0d0d78
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 6bf319d07308..9f0fe1bb4531 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -584,7 +584,30 @@ lib.extendDerivation
    # should be made available to Nix expressions using the
    # derivation (e.g., in assertions).
    passthru)
-  (derivation (derivationArg // lib.optionalAttrs envIsExportable checkedEnv));
+  (
+    let
+      drvAttrs = derivationArg // lib.optionalAttrs envIsExportable checkedEnv;
+      strict = builtins.derivationStrict drvAttrs;
+
+      commonAttrs = drvAttrs // (builtins.listToAttrs outputsList) //
+        { all = map (x: x.value) outputsList;
+          inherit drvAttrs;
+        };
+
+      outputToAttrListElement = outputName:
+        { name = outputName;
+          value = commonAttrs // {
+            outPath = builtins.getAttr outputName strict;
+            drvPath = strict.drvPath;
+            type = "derivation";
+            inherit outputName;
+          };
+        };
+
+      outputsList = map outputToAttrListElement outputs;
+
+    in (builtins.head outputsList).value
+  );
 
 in
   fnOrAttrs:
