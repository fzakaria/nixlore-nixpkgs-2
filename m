From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.customisation.makeDerivationExtensible: factor out from stdenv
Date: Wed, 20 Jul 2022 07:39:33 +0000
Message-ID: <182184.patch.8f3412705a74@nixpkgs.nixlore.dev>
In-Reply-To: <182184@nixpkgs.nixlore.dev>
References: <182184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182184/commits/8f3412705a743ed84746636a73a09c2f267d0120
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function can be reused for builders such as the Python or Haskell
builder.
---
 lib/customisation.nix                   | 63 +++++++++++++++++++++++++
 pkgs/stdenv/generic/make-derivation.nix | 62 +-----------------------
 2 files changed, 65 insertions(+), 60 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index cc9a9b1c55d0..0b61d21ec2bc 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -293,4 +293,67 @@ rec {
       };
     in self;
 
+  /* Convert a builder to take not only `args` but also `self: args`. */
+  makeDerivationExtensible = makeDerivation: let
+
+    # Based off lib.makeExtensible, with modifications:
+    makeDerivationExtensible_ = rattrs:
+      let
+        # NOTE: The following is a hint that will be printed by the Nix cli when
+        # encountering an infinite recursion. It must not be formatted into
+        # separate lines, because Nix would only show the last line of the comment.
+
+        # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
+        args = rattrs (args // { inherit finalPackage; });
+        #              ^^^^
+
+        finalPackage =
+          mkDerivationSimple
+            (f0:
+              let
+                f = self: super:
+                  # Convert f0 to an overlay. Legacy is:
+                  #   overrideAttrs (super: {})
+                  # We want to introduce self. We follow the convention of overlays:
+                  #   overrideAttrs (self: super: {})
+                  # Which means the first parameter can be either self or super.
+                  # This is surprising, but far better than the confusion that would
+                  # arise from flipping an overlay's parameters in some cases.
+                  let x = f0 super;
+                  in
+                    if builtins.isFunction x
+                    then
+                      # Can't reuse `x`, because `self` comes first.
+                      # Looks inefficient, but `f0 super` was a cheap thunk.
+                      f0 self super
+                    else x;
+              in
+                makeDerivationExtensible_
+                  (self: let super = rattrs self; in super // f self super))
+            args;
+      in finalPackage;
+
+    # makeDerivationExtensibleConst == makeDerivationExtensible_ (_: attrs),
+    # but pre-evaluated for a slight improvement in performance.
+    makeDerivationExtensibleConst = attrs:
+      mkDerivationSimple
+        (f0:
+          let
+            f = self: super:
+              let x = f0 super;
+              in
+                if builtins.isFunction x
+                then
+                  f0 self super
+                else x;
+          in
+            makeDerivationExtensible_ (self: attrs // f self attrs))
+        attrs;
+
+    mkDerivationSimple = makeDerivation;
+
+  in fnOrAttrs:
+    if builtins.isFunction fnOrAttrs
+    then makeDerivationExtensible_ fnOrAttrs
+    else makeDerivationExtensibleConst fnOrAttrs;
 }
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 871aed59e35e..4a96334897e9 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -10,61 +10,7 @@ let
     inherit (stdenv) hostPlatform;
   };
 
-  # Based off lib.makeExtensible, with modifications:
-  makeDerivationExtensible = rattrs:
-    let
-      # NOTE: The following is a hint that will be printed by the Nix cli when
-      # encountering an infinite recursion. It must not be formatted into
-      # separate lines, because Nix would only show the last line of the comment.
-
-      # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
-      args = rattrs (args // { inherit finalPackage; });
-      #              ^^^^
-
-      finalPackage =
-        mkDerivationSimple
-          (f0:
-            let
-              f = self: super:
-                # Convert f0 to an overlay. Legacy is:
-                #   overrideAttrs (super: {})
-                # We want to introduce self. We follow the convention of overlays:
-                #   overrideAttrs (self: super: {})
-                # Which means the first parameter can be either self or super.
-                # This is surprising, but far better than the confusion that would
-                # arise from flipping an overlay's parameters in some cases.
-                let x = f0 super;
-                in
-                  if builtins.isFunction x
-                  then
-                    # Can't reuse `x`, because `self` comes first.
-                    # Looks inefficient, but `f0 super` was a cheap thunk.
-                    f0 self super
-                  else x;
-            in
-              makeDerivationExtensible
-                (self: let super = rattrs self; in super // f self super))
-          args;
-    in finalPackage;
-
-  # makeDerivationExtensibleConst == makeDerivationExtensible (_: attrs),
-  # but pre-evaluated for a slight improvement in performance.
-  makeDerivationExtensibleConst = attrs:
-    mkDerivationSimple
-      (f0:
-        let
-          f = self: super:
-            let x = f0 super;
-            in
-              if builtins.isFunction x
-              then
-                f0 self super
-              else x;
-        in
-          makeDerivationExtensible (self: attrs // f self attrs))
-      attrs;
-
-  mkDerivationSimple = overrideAttrs:
+  makeDerivation = overrideAttrs:
 
 
 # `mkDerivation` wraps the builtin `derivation` function to
@@ -511,8 +457,4 @@ lib.extendDerivation
    passthru)
   (derivation derivationArg);
 
-in
-  fnOrAttrs:
-    if builtins.isFunction fnOrAttrs
-    then makeDerivationExtensible fnOrAttrs
-    else makeDerivationExtensibleConst fnOrAttrs
+in lib.customisation.makeDerivationExtensible makeDerivation
