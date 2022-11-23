From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.joinDerivationLeafStrictSep: init
Date: Wed, 23 Nov 2022 13:15:15 +0000
Message-ID: <202517.patch.8ef829ffb379@nixpkgs.nixlore.dev>
In-Reply-To: <202517@nixpkgs.nixlore.dev>
References: <202517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202517/commits/8ef829ffb3793debbdfacbc424353d74dc8881c6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix     |  1 +
 lib/derivations.nix | 35 +++++++++++++++++++++++
 lib/tests/misc.nix  | 70 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 106 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index f90e0161d986..30554a6642bd 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -116,6 +116,7 @@ let
     inherit (self.derivations)
       getDerivationsChildStrict
       lazyDerivation
+      joinDerivationsLeafStrictSep
       ;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
diff --git a/lib/derivations.nix b/lib/derivations.nix
index 66aa50dac31b..dc6486910226 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -2,7 +2,9 @@
 
 let
   inherit (lib)
+    concatStringsSep
     filterAttrs
+    getDerivationsChildStrict
     isAttrs
     isDerivation
     mapAttrs
@@ -138,4 +140,37 @@ in
         )
         v0;
 
+  /*
+    `joinDerivationsLeafStrictSep <sep> <v>` turns the tree of derivations `<v>`
+    into an attribute set of derivations.
+
+    NOTE: This function evaluates too much and should usually be avoided.
+          Specifically it always evaluates all the packages (leaves), even if
+          only a single package was needed. See `getDerivationsChildStrict`.
+
+          A better alternative is to use `//` and perhaps `lib.mapAttrs'` to
+          rename or prefix the attributes.
+
+    If the root of the tree is a derivation, the attribute name `default` will
+    be used.
+
+    If the derivation is one attribute deep, the attribute path is trivially
+    an attribute name. If the derivation is at least one level deep, the
+    function `concatStringsSep <sep>` is used to create the path name.
+
+    If an attribute in `<v>` collides with a generated attribute name, the
+    attribute in the original `<v>` wins.
+  */
+  joinDerivationsLeafStrictSep = sep: v:
+    let
+      isLeaf = _path: isDerivation;
+      joinPath = path:
+        if path == []
+        then "default"
+        else concatStringsSep sep path;
+    in
+      lib.joinAttrsRecursive
+        joinPath
+        isLeaf
+        (getDerivationsChildStrict v);
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index ec1577d81061..b0f2388b75c4 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1638,6 +1638,76 @@ runTests {
     };
   };
 
+  # joinDerivationsLeafStrictSep
+
+  test_joinDerivationsLeafStrictSep = let f = x: x; in {
+    expr = joinDerivationsLeafStrictSep "/" {
+      a = pkg "a";
+      b = {
+        c = pkg "bc";
+      };
+      d = recurseIntoAttrs {
+        e = pkg "de";
+        inherit f;
+        g = recurseIntoAttrs {
+          h = pkg "dgh";
+          inherit f;
+        };
+      };
+      inherit f;
+    };
+    expected = {
+      a = pkg "a";
+      "d/e" = pkg "de";
+      "d/g/h" = pkg "dgh";
+    };
+  };
+
+  test_joinDerivationsLeafStrictSep_singleton = let f = x: x; in {
+    expr = joinDerivationsLeafStrictSep (throw "sep: should be unused") (pkg "a");
+    expected = {
+      default = pkg "a";
+    };
+  };
+
+  test_joinDerivationsLeafStrictSep_shadow = let f = x: x; in {
+    expr = joinDerivationsLeafStrictSep "/" {
+
+      "b/c" = pkg "prior";
+      b = {
+        c = pkg "generated";
+      };
+
+      "B/C" = pkg "PRIOR";
+      B = {
+        C = pkg "GENERATED";
+      };
+
+      "a/b/c" = pkg "prior-a-b-c";
+      a = recurseIntoAttrs {
+        b = recurseIntoAttrs {
+          c = pkg "generated";
+        };
+      };
+
+      "a2/b" = recurseIntoAttrs {
+        "c" = pkg "prior-a2-b-c";
+      };
+      a2 = recurseIntoAttrs {
+        b = recurseIntoAttrs {
+          c = pkg "generated";
+        };
+      };
+
+    };
+    expected = {
+      "b/c" = pkg "prior";
+      "B/C" = pkg "PRIOR";
+      "a/b/c" = pkg "prior-a-b-c";
+      "a2/b/c" = pkg "prior-a2-b-c";
+    };
+  };
+
 
   testTypeDescriptionInt = {
     expr = (with types; int).description;
