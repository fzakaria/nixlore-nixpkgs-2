From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] make-derivation.nix: Use formal for __cleanAttrs
Date: Sun, 19 Feb 2023 23:31:14 +0000
Message-ID: <217243.patch.165a2de2476c@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/165a2de2476cc5160e48ba76bcab2752f7510cf0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a75c0c45ddd2..92daad00f6fc 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -161,6 +161,11 @@ let
 # but for anything complex, be prepared to debug if enabling.
 , __structuredAttrs ? config.structuredAttrsByDefault or false
 
+# Opt-in for those who want a clear separation between attributes that should
+# be used and those that are internal. Also expected to perform slightly better
+# when applied widely.
+, __cleanAttrs ? false
+
 , env ? { }
 
 , ... } @ attrs:
@@ -552,7 +557,7 @@ in
 lib.extendDerivation
   validity.handled
   (
-    lib.optionalAttrs (! attrs.__cleanAttrs or false) {
+    lib.optionalAttrs (! __cleanAttrs) {
      # A derivation that always builds successfully and whose runtime
      # dependencies are the original derivations build time dependencies
      # This allows easy building and distributing of all derivations
@@ -594,7 +599,7 @@ lib.extendDerivation
    // passthru)
   (
       (
-        if attrs.__cleanAttrs or false
+        if __cleanAttrs
         then builtins.intersectAttrs { version = null; } drvAttrs
         else drvAttrs
       )
@@ -607,7 +612,7 @@ lib.extendDerivation
         inherit outputName outputs;
         inherit (strict) drvPath;
         inherit (drvAttrs) name;
-        ${if attrs.__cleanAttrs or false then null else "drvAttrs"} = drvAttrs;
+        ${if __cleanAttrs then null else "drvAttrs"} = drvAttrs;
         outPath = strict.${outputName};
       }
   );
