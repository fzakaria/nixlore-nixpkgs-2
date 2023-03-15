From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.path.has[Proper]Prefix: init
Date: Wed, 15 Mar 2023 18:33:18 +0000
Message-ID: <221361.patch.6c4f51338b2d@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361/commits/6c4f51338b2d70e6a4640c1543f4a3c631d29cdf
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Functions for comparing paths
---
 lib/path/default.nix    | 88 +++++++++++++++++++++++++++++++++++++++++
 lib/path/tests/unit.nix | 36 ++++++++++++++++-
 2 files changed, 123 insertions(+), 1 deletion(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index 35dfad33f0f7..eb0d24bb9523 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -7,6 +7,7 @@ let
     isPath
     split
     match
+    typeOf
     ;
 
   inherit (lib.lists)
@@ -116,6 +117,25 @@ let
         else recurse ([ (baseNameOf path) ] ++ components) (dirOf path);
     in recurse [];
 
+  # Same as lib.path.hasPrefix (see docs), but it can be reused by lib.path.hasProperPrefix as well
+  internalHasPrefix = function: prefix: path:
+    let
+      deconPrefix = deconstructPath prefix;
+      deconPath = deconstructPath path;
+    in
+    assert assertMsg
+      (isPath prefix)
+      "${function}: First argument is of type ${typeOf prefix}, but a path was expected";
+    assert assertMsg
+      (isPath path)
+      "${function}: Second argument is of type ${typeOf path}, but a path was expected";
+    assert assertMsg
+      (deconPrefix.root == deconPath.root) ''
+        ${function}: Filesystem roots must be the same for both paths, but paths with different roots were given:
+            first argument: "${toString prefix}" (root "${toString deconPrefix.root}")
+            second argument: "${toString path}" (root "${toString deconPath.root}")'';
+    take (length deconPrefix.components) deconPath.components == deconPrefix.components;
+
 in /* No rec! Add dependencies on this file at the top. */ {
 
   deconstructPath = path:
@@ -172,6 +192,74 @@ in /* No rec! Add dependencies on this file at the top. */ {
           ${subpathInvalidReason subpath}'';
     path + ("/" + subpath);
 
+  /*
+  Whether the second path is a prefix of the first path, or equal to it.
+  Throws an error if the paths don't share the same filesystem root.
+
+  Laws:
+
+  - Equivalent to whether some subpath exists that can be appended to the first path to get the second path:
+
+        hasPrefix p q <-> exists s . append p s == q
+
+  - `hasPrefix` is a [non-strict partial order](https://en.wikipedia.org/wiki/Partially_ordered_set#Non-strict_partial_order) over the set of all path values
+
+  - `lib.path.hasProperPrefix` is the [corresponding strict partial order](https://en.wikipedia.org/wiki/Partially_ordered_set#Correspondence_of_strict_and_non-strict_partial_order_relations):
+
+        hasPrefix p q <-> hasProperPrefix p q || p == q
+
+  Type:
+    hasPrefix :: Path -> Path -> Bool
+
+  Example:
+    hasPrefix /foo /foo/bar
+    => true
+    hasPrefix /foo /foo
+    => true
+    hasPrefix /foo/bar /foo
+    => false
+    hasPrefix /. /foo
+    => true
+  */
+  hasPrefix =
+    # The potential path prefix
+    prefix:
+    # The path that that might start with the given prefix
+    path:
+    internalHasPrefix "lib.path.hasPrefix" prefix path;
+
+  /*
+  Whether the second path is a prefix of the first path and not equal to it.
+  Throws an error if the paths don't share the same filesystem root.
+
+  Laws:
+
+  - `hasProperPrefix` is a [strict partial order](https://en.wikipedia.org/wiki/Partially_ordered_set#Strict_partial_order) over the set of all path values
+
+  - `lib.path.hasPrefix` is the [corresponding non-strict partial order](https://en.wikipedia.org/wiki/Partially_ordered_set#Correspondence_of_strict_and_non-strict_partial_order_relations):
+
+        hasProperPrefix p q <-> hasPrefix p q && p != q
+
+  Type:
+    hasProperPrefix :: Path -> Path -> Bool
+
+  Example:
+    hasProperPrefix /foo /foo/bar
+    => true
+    hasProperPrefix /foo /foo
+    => false
+    hasProperPrefix /foo/bar /foo
+    => false
+    hasProperPrefix /. /foo
+    => true
+  */
+  hasProperPrefix =
+    # The potential path prefix
+    prefix:
+    # The path that that might start with the given prefix
+    path:
+    internalHasPrefix "lib.path.hasProperPrefix" prefix path && prefix != path;
+
   /* Whether a value is a valid subpath string.
 
   - The value is a string
diff --git a/lib/path/tests/unit.nix b/lib/path/tests/unit.nix
index 61c4ab4d6f2e..c3e759fefe63 100644
--- a/lib/path/tests/unit.nix
+++ b/lib/path/tests/unit.nix
@@ -3,7 +3,7 @@
 { libpath }:
 let
   lib = import libpath;
-  inherit (lib.path) append subpath;
+  inherit (lib.path) hasPrefix hasProperPrefix append subpath;
 
   cases = lib.runTests {
     # Test examples from the lib.path.append documentation
@@ -40,6 +40,40 @@ let
       expected = false;
     };
 
+    testHasPrefixExample1 = {
+      expr = hasPrefix /foo /foo/bar;
+      expected = true;
+    };
+    testHasPrefixExample2 = {
+      expr = hasPrefix /foo /foo;
+      expected = true;
+    };
+    testHasPrefixExample3 = {
+      expr = hasPrefix /foo/bar /foo;
+      expected = false;
+    };
+    testHasPrefixExample4 = {
+      expr = hasPrefix /. /foo;
+      expected = true;
+    };
+
+    testHasProperPrefixExample1 = {
+      expr = hasProperPrefix /foo /foo/bar;
+      expected = true;
+    };
+    testHasProperPrefixExample2 = {
+      expr = hasProperPrefix /foo /foo;
+      expected = false;
+    };
+    testHasProperPrefixExample3 = {
+      expr = hasProperPrefix /foo/bar /foo;
+      expected = false;
+    };
+    testHasProperPrefixExample4 = {
+      expr = hasProperPrefix /. /foo;
+      expected = true;
+    };
+
     # Test examples from the lib.path.subpath.isValid documentation
     testSubpathIsValidExample1 = {
       expr = subpath.isValid null;
