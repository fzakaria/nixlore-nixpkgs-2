From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.getDerivationsChildStrict: init
Date: Wed, 23 Nov 2022 13:15:14 +0000
Message-ID: <202517.patch.cf88ba47bd17@nixpkgs.nixlore.dev>
In-Reply-To: <202517@nixpkgs.nixlore.dev>
References: <202517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202517/commits/cf88ba47bd17dc04be3fc1b8ddd6113204964740
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why implement a bad function? Basically because the _idea_ exists
and we can't kill an idea. The best we can do is catch anyone who
tries to use it, and inform them.
---
 lib/default.nix     |  5 ++++-
 lib/derivations.nix | 42 +++++++++++++++++++++++++++++++++++++++-
 lib/tests/misc.nix  | 47 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 92 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 26c507d61498..f90e0161d986 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -113,7 +113,10 @@ let
     inherit (self.customisation) overrideDerivation makeOverridable
       callPackageWith callPackagesWith extendDerivation hydraJob
       makeScope makeScopeWithSplicing;
-    inherit (self.derivations) lazyDerivation;
+    inherit (self.derivations)
+      getDerivationsChildStrict
+      lazyDerivation
+      ;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
       hiPrioSet getLicenseFromSpdxId getExe;
diff --git a/lib/derivations.nix b/lib/derivations.nix
index dce98b46ddb9..66aa50dac31b 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -1,7 +1,13 @@
 { lib }:
 
 let
-  inherit (lib) throwIfNot;
+  inherit (lib)
+    filterAttrs
+    isAttrs
+    isDerivation
+    mapAttrs
+    throwIfNot
+    ;
 in
 {
   /*
@@ -98,4 +104,38 @@ in
       # `lazyDerivation` caller knew a shortcut, be taken from there.
       meta = args.meta or checked.meta;
     } // passthru;
+
+  /*
+    getDerivationsChildStrict :: attrs -> (let tree = either package (attrsOf tree); in tree)
+
+    NOTE: This function evaluates too much and should usually be avoided.
+
+    Traverses a potentially nested attribute set of derivations and
+    non-derivations in approximately the way `nix-build` would.
+    Notably, this does not take into account restrictions on the attribute name.
+
+    "Child strict" refers to an unfortunate but required property of this function.
+    In order to determine whether any attribute should be returned at all, it must
+    evaluate the value of the attribute.
+    This lack of laziness is a performance risk, so it is best to specify your
+    packages and package sets in a way that does not require this function.
+
+    The `recurseForDerivations` attribute gets removed from the returned tree,
+    as it does not contain a derivation, or any information that can't be
+    recovered from `(attrs.type or null) == "derivation"`.
+  */
+  getDerivationsChildStrict = v0:
+    if isDerivation v0
+    then v0
+    else
+      lib.concatMapAttrs
+        (k: v:
+          if isDerivation v
+          then { ${k} = v; }
+          else if v.recurseForDerivations or false
+          then { ${k} = mapAttrs (k: lib.getDerivationsChildStrict) (filterAttrs (k: isAttrs) v); }
+          else { }
+        )
+        v0;
+
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index fe0e3e37ce83..ec1577d81061 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1592,6 +1592,53 @@ runTests {
     expected = derivation;
   };
 
+  # getDerivationsChildStrict
+
+  test_getDerivationsChildStrict = {
+    expr = getDerivationsChildStrict {
+      a = pkg "a";
+      b = {
+        c = pkg "bc";
+      };
+      d = recurseIntoAttrs {
+        e = pkg "de";
+      };
+    };
+    expected = {
+      a = pkg "a";
+      d = {
+        e = pkg "de";
+      };
+    };
+  };
+
+  test_getDerivationsChildStrict_singleton = {
+    expr = getDerivationsChildStrict (pkg "a");
+    expected = pkg "a";
+  };
+
+
+  test_getDerivationsChildStrict_fun = let f = x: x; in {
+    expr = getDerivationsChildStrict {
+      a = pkg "a";
+      b = {
+        c = pkg "bc";
+      };
+      d = recurseIntoAttrs {
+        e = pkg "de";
+        inherit f;
+      };
+      inherit f;
+    };
+    expected = {
+      a = pkg "a";
+      d = {
+        e = pkg "de";
+      };
+    };
+  };
+
+
   testTypeDescriptionInt = {
     expr = (with types; int).description;
     expected = "signed integer";
