From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] mkDerivation: Remove inputDerivation from __cleanAttrs packages
Date: Sun, 19 Feb 2023 23:30:57 +0000
Message-ID: <217243.patch.9b45ecd2a6ef@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/9b45ecd2a6ef5c65a4d1892d1302b307e53b1d78
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index eb69a0130146..2c1550b62e07 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -547,7 +547,8 @@ in
 
 lib.extendDerivation
   validity.handled
-  ({
+  (
+    lib.optionalAttrs (! attrs.__cleanAttrs or false) {
      # A derivation that always builds successfully and whose runtime
      # dependencies are the original derivations build time dependencies
      # This allows easy building and distributing of all derivations
@@ -578,10 +579,11 @@ lib.extendDerivation
        disallowedReferences = [ ];
        disallowedRequisites = [ ];
      });
-
+     inherit passthru;
+   }
+   // {
      inherit meta overrideAttrs;
    }
-   // lib.optionalAttrs (! attrs.__cleanAttrs or false) { inherit passthru; }
    # Pass through extra attributes that are not inputs, but
    # should be made available to Nix expressions using the
    # derivation (e.g., in assertions).
@@ -593,11 +595,11 @@ lib.extendDerivation
       outputs = drvAttrs.outputs or ["out"];
       outputName = lib.head outputs;
     in
-      lib.optionalAttrs (! attrs.__cleanAttrs or false) drvAttrs
+      lib.optionalAttrs (! attrs.__cleanAttrs or false) (drvAttrs // { inherit drvAttrs; })
       // lib.genAttrs outputs (o: strict.${o})
       // {
         type = "derivation";
-        inherit drvAttrs outputName;
+        inherit outputName;
         inherit (strict) drvPath;
         inherit (drvAttrs) name;
         outPath = strict.${outputName};
