From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Mon, 03 Oct 2022 10:36:56 +0000
Message-ID: <194207.patch.7b2f9a519663@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207/commits/7b2f9a519663edc78b36d44825055dc63262cc10
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #194056
Alternative implementation to #80582

`nixpkgs.config` is now a freeform-type which imports the
`<nixpkgs/pkgs/top-level/config.nix>`-module. This brings the following
benefits:

* Proper merging (to a certain degree, more details later) of several
  `nixpkgs.config` declarations.

* `allowUnfree` and friends appear in the NixOS manual.

To be precise, this means that something like this is now possible:

    {
      nixpkgs = mkMerge [
        { allowUnfree = false; }
        { allowUnfree = mkForce true; }
      ];
    }

Previously this would lead to a bogus attr-set, namely

    { _type = "override"; content = true; priority = 50; }

since no merging for this option-type was implemented.

This however has certain limitations. For instance

    nixpkgs.config.allowUnfree = mkForce false;

works fine whereas

    nixpkgs.config.virtualbox.enableExtensionPack = mkForce true;

doesn't. This is because we use `types.raw` inside the config-module for
`nixpkgs` which doesn't merge undeclared attribute-sets (such as
`virtualbox`). This is because we don't know if any attribute-set is
actually mergeable, for further details see the previous discussion[1].

A basic type has been implemented for the (actually deprecated)
mechanisms `packageOverrides`/`perlPackageOverrides`. This one basically
applies the `pkgs` argument onto each definition of this function, so
e.g. the following expression

    {
      nixpkgs.config = mkMerge [
        { packageOverrides = pkgs: { randomattr = 23; }; }
        { packageOverrides = pkgs: { randomattr = pkgs.randomattr + 19; }; }
      ];
    }

adds an attribute `randomattr` of value `42` to `_module.args.pkgs`.

[1] https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1267002199
---
 lib/tests/modules.sh                   |  4 +++
 lib/tests/modules/override-fn-type.nix | 34 ++++++++++++++++++++++++++
 lib/types.nix                          | 23 +++++++++++++++++
 nixos/modules/misc/nixpkgs.nix         | 30 +----------------------
 pkgs/top-level/config.nix              | 18 +++++++++++++-
 5 files changed, 79 insertions(+), 30 deletions(-)
 create mode 100644 lib/tests/modules/override-fn-type.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 57d3b5a76cec..d8b3a9e76aa3 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -348,6 +348,10 @@ checkConfigOutput 'ok' config.freeformItems.foo.bar ./adhoc-freeformType-survive
 # because of an `extendModules` bug, issue 168767.
 checkConfigOutput '^1$' config.sub.specialisation.value ./extendModules-168767-imports.nix
 
+checkConfigOutput '^24$' config.result.test ./override-fn-type.nix
+checkConfigOutput '^25$' config.result.test2 ./override-fn-type.nix
+checkConfigOutput '^1$' config.result.test3 ./override-fn-type.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/override-fn-type.nix b/lib/tests/modules/override-fn-type.nix
new file mode 100644
index 000000000000..0417d97cf41d
--- /dev/null
+++ b/lib/tests/modules/override-fn-type.nix
@@ -0,0 +1,34 @@
+{ lib, config, ... }: with lib; {
+  options.packageOverrides = mkOption {
+    default = const {};
+    type = types.overrideFnType;
+  };
+  options.result = mkOption {
+    type = types.attrs;
+  };
+  config = mkMerge [
+    {
+      packageOverrides = pkgs: {
+        test = pkgs.num + 1;
+      };
+    }
+    {
+      packageOverrides = pkgs: {
+        test2 = pkgs.test + 1;
+      };
+    }
+    {
+      packageOverrides = mkAfter (pkgs: {
+        test3 = 1;
+      });
+    }
+    {
+      packageOverrides = pkgs: {
+        test3 = 2;
+      };
+    }
+    {
+      result = config.packageOverrides { num = 23; };
+    }
+  ];
+}
diff --git a/lib/types.nix b/lib/types.nix
index 9b2c5e846ad1..305e08c02adf 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -4,6 +4,7 @@
 
 let
   inherit (lib)
+    const
     elem
     flip
     isAttrs
@@ -884,6 +885,28 @@ rec {
     # Augment the given type with an additional type check function.
     addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
 
+    # EXPERIMENTAL
+    # Known issue:
+    # Overrides composition does not compose symmetrically, exposing the arbitrary
+    # nature of module `imports` ordering in a potentially harmful manner.
+    # TODO
+    #  - Restrict override composition by `throw`-ing when any two layers contain the
+    #    same attribute name, which may create an `imports` ordering dependency.
+    #    (a layer is the result of applying one or more override functions)
+    #  - Apply this restriction only to unordered layers, which means layers that
+    #    have the same `mkOrder` number.
+    #  - Document this type in the NixOS manual
+    overrideFnType = mkOptionType {
+      name = "overrides";
+      check = builtins.isFunction;
+      merge = const
+        (foldl'
+          (final: override: pkgs:
+            let
+              final' = final pkgs;
+            in final' // (override.value (pkgs // final')))
+          (const {}));
+    };
   };
 };
 
diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index e8becb6bf8cc..12cbda70bc9f 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -14,34 +14,6 @@ let
     then f x
     else f;
 
-  mergeConfig = lhs_: rhs_:
-    let
-      lhs = optCall lhs_ { inherit pkgs; };
-      rhs = optCall rhs_ { inherit pkgs; };
-    in
-    recursiveUpdate lhs rhs //
-    optionalAttrs (lhs ? packageOverrides) {
-      packageOverrides = pkgs:
-        optCall lhs.packageOverrides pkgs //
-        optCall (attrByPath ["packageOverrides"] ({}) rhs) pkgs;
-    } //
-    optionalAttrs (lhs ? perlPackageOverrides) {
-      perlPackageOverrides = pkgs:
-        optCall lhs.perlPackageOverrides pkgs //
-        optCall (attrByPath ["perlPackageOverrides"] ({}) rhs) pkgs;
-    };
-
-  configType = mkOptionType {
-    name = "nixpkgs-config";
-    description = "nixpkgs config";
-    check = x:
-      let traceXIfNot = c:
-            if c x then true
-            else lib.traceSeqN 1 x false;
-      in traceXIfNot isConfig;
-    merge = args: foldr (def: mergeConfig def.value) {};
-  };
-
   overlayType = mkOptionType {
     name = "nixpkgs-overlay";
     description = "nixpkgs overlay";
@@ -156,7 +128,7 @@ in
         ''
           { allowBroken = true; allowUnfree = true; }
         '';
-      type = configType;
+      type = types.submodule ../../../pkgs/top-level/config.nix;
       description = lib.mdDoc ''
         The configuration of the Nix Packages collection.  (For
         details, see the Nixpkgs documentation.)  It allows you to set
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index a47655f11424..c6bf92aea0b6 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -131,10 +131,26 @@ let
     checkMeta = mkOption {
       type = types.bool;
       default = false;
-      description = ''
+      description = lib.mdDoc ''
         Whether to check that the `meta` attribute of derivations are correct during evaluation time.
       '';
     };
+
+    packageOverrides = mkOption {
+      default = const {};
+      type = types.overrideFnType;
+      description = lib.mdDoc ''
+        **Not recommended.** Use `overlays` instead!
+      '';
+    };
+
+    perlPackageOverrides = mkOption {
+      default = const {};
+      type = types.overrideFnType;
+      description = lib.mdDoc ''
+        A function that takes the final set of Perl packages and returns an attribute set of packages to add or change.
+      '';
+    };
   };
 
 in {
