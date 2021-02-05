From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] lib.filesystem.pathHasPrefix: init
Date: Fri, 05 Feb 2021 23:28:50 +0000
Message-ID: <112083.patch.d0d5abf303e5@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/d0d5abf303e5961ee7f1d82d0351189ed2f4e41f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/filesystem.nix            | 30 ++++++++++++++++
 lib/tests/filesystem-test.nix | 67 +++++++++++++++++++++++++++++++++++
 lib/tests/filesystem.sh       | 15 ++++++++
 lib/tests/release.nix         |  3 ++
 4 files changed, 115 insertions(+)
 create mode 100644 lib/tests/filesystem-test.nix
 create mode 100755 lib/tests/filesystem.sh

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 0a1275e547cf..f46430191f9c 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -1,4 +1,14 @@
 { lib }:
+
+let
+  inherit (lib.strings)
+    hasPrefix
+    ;
+  inherit (lib.filesystem)
+    pathHasPrefix
+    ;
+in
+
 { # haskellPathsInDir : Path -> Map String Path
   # A map of all haskell packages defined in the given path,
   # identified by having a cabal file with the same name as the
@@ -54,4 +64,24 @@
       dir + "/${name}"
   ) (builtins.readDir dir));
 
+  # pathHasPrefix : Path -> Path -> Bool
+  # pathHasPrefix ancestor somePath
+  #
+  # Return true iff, disregarding trailing slashes,
+  #   - somePath is below ancestor
+  #   - or equal to ancestor
+  #
+  # Equivalently, return true iff you can reach ancestor by starting at somePath
+  # and traversing the `..` node zero or more times.
+  pathHasPrefix = prefixPath: otherPath:
+    let
+      normalizedPathString = pathLike: toString (/. + pathLike);
+      pre = normalizedPathString prefixPath;
+      other = normalizedPathString otherPath;
+    in
+      if pre == "/" # root is the only path that already ends in "/"
+      then true
+      else
+        hasPrefix (pre + "/") (other + "/");
+
 }
diff --git a/lib/tests/filesystem-test.nix b/lib/tests/filesystem-test.nix
new file mode 100644
index 000000000000..3618957e46b8
--- /dev/null
+++ b/lib/tests/filesystem-test.nix
@@ -0,0 +1,67 @@
+let
+  lib = import ../.;
+  inherit (lib) filesystem concatMap;
+  inherit (filesystem) pathHasPrefix pathIntersects;
+  inherit (import ./property-test.nix) forceChecks withItems;
+
+  somePaths = [
+    /.
+    /foo
+    /bar
+    "/bar"
+    /foo/foo
+    /foo/bar
+    /bar/foo/bar
+    /foo/bar/foo
+  ];
+
+  alternatePathHasPrefix = prefixPath: otherPath:
+    let
+      normalizedPathString = pathLike: toString (/. + pathLike);
+      pre = normalizedPathString prefixPath;
+      other = normalizedPathString otherPath;
+    in
+      if other == pre
+      then true
+      else if other == "/"
+      then false
+      else alternatePathHasPrefix pre (dirOf other);
+
+in
+
+################
+# pathHasPrefix
+
+# basics
+assert pathHasPrefix /foo /foo;
+assert pathHasPrefix /foo /foo/bar;
+assert !pathHasPrefix /foo /bar;
+assert pathHasPrefix /foo/a /foo/a;
+assert pathHasPrefix /foo/a /foo/a/b;
+assert !pathHasPrefix /foo/a/b /foo/a;
+assert pathHasPrefix /. /foo;
+assert !pathHasPrefix /foo /.;
+
+# strings are normalized
+assert pathHasPrefix "/foo" "/foo/bar";
+assert pathHasPrefix "/foo" "/foo////bar";
+assert pathHasPrefix "/foo" "/foo/bar/";
+# This fits Nix's disregard for trailing slashes. Not great, but doing the opposite isn't great either.
+assert pathHasPrefix "/foo/" "/foo";
+assert pathHasPrefix "/foo" "/foo/";
+
+assert !pathHasPrefix /foo /.;
+assert !pathHasPrefix /foo /bar/foo;
+assert !pathHasPrefix /foo /foof; # not a simple string comparison
+
+
+assert forceChecks (
+  withItems "prefix" somePaths (prefix:
+    withItems "other" somePaths (other:
+      assert pathHasPrefix prefix other == alternatePathHasPrefix prefix other; {}
+    )
+  )
+);
+
+
+{}
diff --git a/lib/tests/filesystem.sh b/lib/tests/filesystem.sh
new file mode 100755
index 000000000000..a809d36423e6
--- /dev/null
+++ b/lib/tests/filesystem.sh
@@ -0,0 +1,15 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+# Use
+#     || die
+die() {
+  echo >&2 "test case failed: " "$@"
+  exit 1
+}
+
+cd "$(dirname ${BASH_SOURCE[0]})"
+
+nix-instantiate --eval --json --show-trace filesystem-test.nix >/dev/null || die filesystem-test.nix
+
+echo tests ok
diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index c3b05251f709..424a800c9706 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -32,5 +32,8 @@ pkgs.runCommandNoCC "nixpkgs-lib-tests" {
     echo "Running lib/tests/sources.sh"
     TEST_LIB=$PWD/lib bash lib/tests/sources.sh
 
+    echo "Running lib/tests/filesystem.sh"
+    bash lib/tests/filesystem.sh
+
     touch $out
 ''
