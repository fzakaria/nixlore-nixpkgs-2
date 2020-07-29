From: "Lily Ballard" <lily@sb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] stdenv.mkDerivation: Accept a fixed-point function arg
Date: Wed, 29 Jul 2020 22:33:50 +0000
Message-ID: <94198.patch.819f004eec40@nixpkgs.nixlore.dev>
In-Reply-To: <94198@nixpkgs.nixlore.dev>
References: <94198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94198/commits/819f004eec4020dfec90e0736b0e93db40a2bfc6
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv.mkDerivation normally takes an attrset, which is often defined
using `rec { … }` in order to allow attributes such as `version` to be
referenced inside of other attributes such as `src`. This causes a
problem with `overrideAttrs` where the override needs to deeply override
everywhere the modified attributes are referenced.

With this change it can now take a fixed-point function of the form
`(self: attrs)` where the `self` parameter is the full attrset passed to
`mkDerivation`. In the absence of overrides, lookups in `self` behave
identically to using `rec { … }`, but if `overrideAttrs` is invoked the
`self` attribute contains the modified attributes.
---
 pkgs/stdenv/generic/make-derivation.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 993ae68e9e81..aa9904b428e2 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -7,7 +7,7 @@ let
     # to build it. This is a bit confusing for cross compilation.
     inherit (stdenv) hostPlatform;
   };
-in rec {
+
   # `mkDerivation` wraps the builtin `derivation` function to
   # produce derivations that use this stdenv and its shell.
   #
@@ -18,7 +18,7 @@ in rec {
   #
   # * https://nixos.org/nix/manual/#ssec-derivation
   #   Explanation about derivations in general
-  mkDerivation =
+  mkDerivation' =
     {
 
     # These types of dependencies are all exhaustively documented in
@@ -90,6 +90,9 @@ in rec {
     , patches ? []
 
     , ... } @ attrs:
+    # overrideAttrs needs access to the pre-evaluation attrs arg if it's a fixed-point function.
+    # since our caller evaluates that for us, it gets to provide overrideAttrs too.
+    overrideAttrs:
 
     let
       # TODO(@oxij, @Ericson2314): This is here to keep the old semantics, remove when
@@ -336,8 +339,7 @@ in rec {
       lib.extendDerivation
         validity.handled
         ({
-           overrideAttrs = f: mkDerivation (attrs // (f attrs));
-           inherit meta passthru;
+           inherit meta overrideAttrs passthru;
          } //
          # Pass through extra attributes that are not inputs, but
          # should be made available to Nix expressions using the
@@ -345,4 +347,13 @@ in rec {
          passthru)
         (derivation derivationArg);
 
+in rec {
+  # Allow `mkDerivation` to take either an attrset directly, or a fixed-point function that has a
+  # `self:` argument. The latter avoids the issues with using `rec { … }` and `overrideAttrs`.
+  mkDerivation =
+    attrs:
+    let
+      attrFun = if lib.isFunction attrs then attrs else (_: attrs);
+      overrideAttrs = f: mkDerivation (self: let super = attrFun self; in super // (f super));
+    in mkDerivation' (lib.fix attrFun) overrideAttrs;
 }
