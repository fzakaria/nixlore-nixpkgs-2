From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] make-derivation.nix: Remove a `let`
Date: Sun, 19 Feb 2023 23:31:06 +0000
Message-ID: <217243.patch.fac41dda05a7@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/fac41dda05a7c63ec043d1d41e1042a701145fdd
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 93a5ca798e1d..80b47d0d631f 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -545,6 +545,10 @@ else let
         "The ‘env’ attribute set can only contain derivation, string, boolean or integer attributes. The ‘${n}’ attribute is of type ${builtins.typeOf v}."; v)
       env;
 
+  drvAttrs = derivationArg // lib.optionalAttrs envIsExportable checkedEnv;
+  strict = builtins.derivationStrict drvAttrs;
+  outputName = lib.head outputs;
+
 in
 
 lib.extendDerivation
@@ -592,12 +596,6 @@ lib.extendDerivation
    # derivation (e.g., in assertions).
    // passthru)
   (
-    let
-      drvAttrs = derivationArg // lib.optionalAttrs envIsExportable checkedEnv;
-      strict = builtins.derivationStrict drvAttrs;
-      outputs = drvAttrs.outputs or ["out"];
-      outputName = lib.head outputs;
-    in
       (
         if attrs.__cleanAttrs or false
         then builtins.intersectAttrs { version = null; } drvAttrs
