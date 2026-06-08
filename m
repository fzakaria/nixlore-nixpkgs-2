From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Add postTransform
Date: Mon, 08 Jun 2026 06:59:46 +0000
Message-ID: <163601.c4646191381@nixpkgs.nixlore.dev>
In-Reply-To: <163601@nixpkgs.nixlore.dev>
References: <163601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163601#issuecomment-4646191381
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a combination of rebasing this PR (to get the more recent merge options into submodules behaviour) and the following super hacky proof-of-concept patch, I was able to get type-merging "working" with `postTransform`. The main issue I ran into was making `typeMerge` symetrical, which I hacked with some special cases.
```patch
commit 8c43e445a75c4768ba598fc5eb486feeb44a3ac1
Author: Matt Sturgeon <matt@sturgeon.me.uk>
Date:   Mon Jun 8 07:07:42 2026 +0100

    lib.types.postTransform: sub-option merging

diff --git a/lib/modules.nix b/lib/modules.nix
index 2820aa921bf2..b6913ee7a211 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -893,7 +893,8 @@ let
           }
         else if optionDecls != [ ] then
           if
-            all (x: x.options.type.name or null == "submodule") optionDecls
+            # TODO: handle postTransform specially to check if it is transforming a submodule
+            all (x: elem x.options.type.name or null ["submodule" "postTransform"]) optionDecls
           # Raw options can only be merged into submodules. Merging into
           # attrsets might be nice, but ambiguous. Suppose we have
           # attrset as a `attrsOf submodule`. User declares option
@@ -1015,7 +1016,7 @@ let
         let
           t = res.type;
           t' = opt.options.type;
-          mergedType = t.typeMerge t'.functor;
+          mergedType = if t'.name == "postTransform" then t'.typeMerge t.functor else t.typeMerge t'.functor;
           typesMergeable = mergedType != null;
 
           # TODO: Remove this when all downstream reliances of internals: 'functor.wrapped' are sufficiently migrated.
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index c77c1ae331d3..b7402c36aa44 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -409,6 +409,9 @@ checkExpression './graph/test.nix'
 
 # Check transformed value
 checkConfigOutput '^"42"$' config.value ./declare-transformed-value.nix
+checkConfigError 'attribute .foo. in selection path .config.values.foo. not found' config.values.foo ./declare-transformed-value-type-merging.nix
+checkConfigOutput '^"world"$' config.values.hello ./declare-transformed-value-type-merging.nix
+checkConfigOutput '^"option"$' config.values.type-merged ./declare-transformed-value-type-merging.nix
 
 # Check mkAliasOptionModule.
 checkConfigOutput '^true$' config.enable ./alias-with-priority.nix
diff --git a/lib/tests/modules/declare-transformed-value-type-merging.nix b/lib/tests/modules/declare-transformed-value-type-merging.nix
new file mode 100644
index 000000000000..d0770b1df365
--- /dev/null
+++ b/lib/tests/modules/declare-transformed-value-type-merging.nix
@@ -0,0 +1,38 @@
+{ lib, ... }:
+
+let
+  customType = lib.types.postTransform (lib.flip removeAttrs [ "foo" ]) (lib.types.submodule {
+    options = {
+      foo = lib.mkOption {
+        description = "removed in transform";
+      };
+      hello = lib.mkOption {
+        description = "not removed in transform";
+      };
+      world = lib.mkOption {
+        description = "not removed in transform";
+      };
+    };
+  });
+in
+
+{
+  imports = [
+    {
+      options.values = lib.mkOption {
+        type = customType;
+        default = { };
+      };
+    }
+    {
+      options.values.type-merged = lib.mkOption {
+        description = "sub-option added via type-merging";
+      };
+    }
+  ];
+  config.values = {
+    foo = "bar";
+    hello = "world";
+    type-merged = "option";
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 1b3d73002679..06cccfc7cb0d 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1870,6 +1870,13 @@ rec {
     # `postTransform $x` and an `$x`, as one may expect to be able to.
     # For the best ux, postTransform should probably get special treatment
     # in the type merging algorithm.
+
+    # TODO: handle detecting whether functor is for a postTransform or a delegate type
+    #
+    # For now, assume it is for the delegate type
+    # FIXME: this isn't symmetrical e.g. if we have `type.typeMerge (postTransform.functor)`
+    typeMerge = functor: postTransform f (type.typeMerge functor);
+    substSubModules = m: postTransform f (type.substSubModules m);
   };
 
   /**
@@ -1952,7 +1959,7 @@ rec {
     a: b:
     assert isOptionType a && isOptionType b;
     let
-      merged = a.typeMerge b.functor;
+      merged = if b.name == "postTransform" then b.typeMerge a.functor else a.typeMerge b.functor;
     in
     if merged == null then setType "merge-error" { error = "Cannot merge types"; } else merged;
 
```
Maybe we can solve the symmetry issue by defining custom `typeMerge` __and__ `functor` attributes?
