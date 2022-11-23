From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.joinAttrsRecursive: init
Date: Wed, 23 Nov 2022 13:15:13 +0000
Message-ID: <202517.patch.3031370f8039@nixpkgs.nixlore.dev>
In-Reply-To: <202517@nixpkgs.nixlore.dev>
References: <202517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202517/commits/3031370f80392dd73f7413dab6442b7e2da9f298
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 38 ++++++++++++++++++++++++++++++++++++++
 lib/default.nix    |  2 +-
 lib/tests/misc.nix | 30 ++++++++++++++++++++++++++++++
 3 files changed, 69 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 1f11eaaa823d..5dc10474bd90 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -125,6 +125,44 @@ rec {
   */
   concatMapAttrs = f: flip pipe [ (mapAttrs f) attrValues (foldl' mergeAttrs { }) ];
 
+  /*
+    `joinAttrsRecursive <joinPath> <upTo>` flattens nested attribute sets by
+    joining the attribute paths using the user-supplied `<joinPath>` function,
+    up to paths where `<upTo>` returns `true`.
+
+    Type:
+      joinAttrsRecursive ::
+        (listOf str -> str) ->
+        (listOf str -> attrs -> bool) ->
+        attrs ->
+        attrs
+
+    Example:
+      joinAttrsRecursive
+        (concatStringsSep ".")
+        (_path: isDerivation)
+        {
+          a.b.c = pkg "one";
+          a.b.d = pkg "two";
+          a.e = pkg "three" // { f = pkg "four"; };
+        };
+      => {
+        "a.b.c" = pkg "one";
+        "a.b.d" = pkg "two";
+        "a.e" = pkg "three" // { f = pkg "four"; };
+      };
+
+  */
+  joinAttrsRecursive = joinNames: stop:
+    let
+      go = prefix: v:
+        if (!isAttrs v) || stop prefix v then
+          { ${joinNames prefix} = v; }
+        else
+          concatMapAttrs
+            (name: value: go (prefix ++ [name]) value)
+            v;
+    in go [];
 
   /* Update or set specific paths of an attribute set.
 
diff --git a/lib/default.nix b/lib/default.nix
index 8fea4b8ad637..26c507d61498 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -78,7 +78,7 @@ let
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
-      filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
+      filterAttrsRecursive foldlAttrs foldAttrs joinAttrsRecursive collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList concatMapAttrs mapAttrsRecursive mapAttrsRecursiveCond
       genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 231f19c513eb..fe0e3e37ce83 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -23,6 +23,12 @@ let
     inherit expected;
   };
 
+  pkg = name: derivation {
+    system = "fake-system";
+    builder = "/fake";
+    inherit name;
+  };
+
 in
 
 runTests {
@@ -538,6 +544,30 @@ runTests {
     };
   };
 
+  test_joinAttrsRecursive = {
+    expr = joinAttrsRecursive (concatStringsSep ".") (_path: isDerivation) {
+      a.b.c = pkg "abc";
+      a.b.d = pkg "abd";
+      a.e = pkg "e" // { f = pkg "f"; };
+    };
+    expected = {
+      "a.b.c" = pkg "abc";
+      "a.b.d" = pkg "abd";
+      "a.e" = pkg "e" // { f = pkg "f"; };
+    };
+  };
+
+  test_joinAttrsRecursive_empty = {
+    expr =
+      joinAttrsRecursive
+        (concatStringsSep ".")
+        (path: assert path == []; isDerivation)
+        (pkg "abc");
+    expected = {
+      "" = pkg "abc";
+    };
+  };
+
   # code from example
   testFoldlAttrs = {
     expr = {
