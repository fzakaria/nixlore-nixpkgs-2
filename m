From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] lib.filesystem.{commonPath,absolutePathComponentsBetween}: init
Date: Fri, 05 Feb 2021 23:28:51 +0000
Message-ID: <112083.patch.66bc292fbf3f@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/66bc292fbf3fbfc3eeb767135f5fd81269fe8bf6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix            | 39 +++++++++++++++++++++++++++++++++++
 lib/tests/filesystem-test.nix | 38 ++++++++++++++++++++++++++++++++--
 lib/tests/property-test.nix   |  5 ++++-
 3 files changed, 79 insertions(+), 3 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index f46430191f9c..75aa891122c8 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -84,4 +84,43 @@ in
       else
         hasPrefix (pre + "/") (other + "/");
 
+
+  # commonPath : PathLike -> PathLike -> Path
+  #
+  # Find the common ancestory; the longest prefix path that is common between
+  # the input paths.
+  commonPath = a: b:
+    let
+      b' = /. + b;
+      go = c:
+        if pathHasPrefix c b'
+        then c
+        else go (dirOf c);
+    in
+      go (/. + a);
+
+  # absolutePathComponentsBetween : PathOrString -> PathOrString -> [String]
+  # absolutePathComponentsBetween ancestor descendant
+  #
+  # Returns the path components that form the path from ancestor to descendant.
+  # Will not return ".." components, which is a feature. Throws when ancestor
+  # and descendant arguments aren't in said relation to each other.
+  #
+  # Example:
+  #
+  #   absolutePathComponentsBetween /a     /a/b/c == ["b" "c"]
+  #   absolutePathComponentsBetween /a/b/c /a/b/c == []
+  absolutePathComponentsBetween =
+    ancestor: descendant:
+      let
+        a' = /. + ancestor;
+        go = d:
+          if a' == d
+          then []
+          else if d == /.
+          then throw "absolutePathComponentsBetween: path ${toString ancestor} is not an ancestor of ${toString descendant}"
+          else go (dirOf d) ++ [(baseNameOf d)];
+      in
+        go (/. + descendant);
+
 }
diff --git a/lib/tests/filesystem-test.nix b/lib/tests/filesystem-test.nix
index 3618957e46b8..2866c3c84bd7 100644
--- a/lib/tests/filesystem-test.nix
+++ b/lib/tests/filesystem-test.nix
@@ -1,8 +1,13 @@
 let
   lib = import ../.;
   inherit (lib) filesystem concatMap;
-  inherit (filesystem) pathHasPrefix pathIntersects;
-  inherit (import ./property-test.nix) forceChecks withItems;
+  inherit (filesystem)
+    pathHasPrefix
+    pathIntersects
+    absolutePathComponentsBetween
+    commonPath
+    ;
+  inherit (import ./property-test.nix) forceChecks withItems throws;
 
   somePaths = [
     /.
@@ -64,4 +69,33 @@ assert forceChecks (
 );
 
 
+########################
+# absolutePathComponentsBetween
+
+assert absolutePathComponentsBetween /a /a/b/c == ["b" "c"];
+assert absolutePathComponentsBetween /a/b /a/b/c == ["c"];
+assert absolutePathComponentsBetween /a/b/c /a/b/c == [];
+assert throws (absolutePathComponentsBetween /a /.);
+assert throws (absolutePathComponentsBetween /a /b);
+
+
+################
+# commonPath
+
+assert commonPath /a /a == /a;
+assert commonPath /a "/a" == /a;
+assert commonPath "/a" /a == /a;
+
+assert commonPath /a /a/b == /a;
+assert commonPath /a/b /a == /a;
+
+assert commonPath /a /a/b == /a;
+assert commonPath /a/b /a/c == /a;
+assert commonPath /a/b /a/c/d == /a;
+assert commonPath /a/b/c /a/b/d == /a/b;
+assert commonPath /a/b/c /a/b/c == /a/b/c;
+assert commonPath /a/b /. == /.;
+assert commonPath /. /. == /.;
+
 {}
+
diff --git a/lib/tests/property-test.nix b/lib/tests/property-test.nix
index efb26425df78..c564b0d5240e 100644
--- a/lib/tests/property-test.nix
+++ b/lib/tests/property-test.nix
@@ -78,6 +78,9 @@ let
       true
       items;
 
+  # true iff the argument throws an exception
+  throws = a: ! (builtins.tryEval a).success;
+
 in {
-  inherit forceChecks withItems;
+  inherit forceChecks withItems throws;
 }
