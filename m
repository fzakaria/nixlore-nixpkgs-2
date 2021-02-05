From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] lib.sources.{pointAt -> focusAt}
Date: Fri, 05 Feb 2021 23:29:07 +0000
Message-ID: <112083.patch.7eedeed0f9ee@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/7eedeed0f9ee6931d58c73fd940ca8976eb29b3d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A less ambiguous name that can also be used as a noun.

Also who doesn't love focus these days?
---
 lib/sources.nix      | 24 ++++++++++++------------
 lib/tests/sources.sh | 12 ++++++------
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index 8a6e4349f61f..f4e9bac8fa39 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -93,8 +93,8 @@ let
   #             The function will be combined with the && operator such
   #             that src.filter is called lazily.
   #             The entire store path is filtered, including the files that are
-  #             accessible via relative path from the subpath pointed to by
-  #             `pointAt` or `union`.
+  #             accessible via relative path from the subpath focused on by
+  #             `focusAt` or `union`.
   #             For implementing a filter, see
   #             https://nixos.org/nix/manual/#builtin-filterSource
   #
@@ -122,7 +122,7 @@ let
     and the build script will `cd` into the path that corresponds to `base`.
 
     The result will match the first argument with respect to the name and
-    original location of the subpath (see `sources.pointAt`).
+    original location of the subpath (see `sources.focusAt`).
 
     Type:
       extend : SourceLike -> [SourceLike] -> Source
@@ -173,7 +173,7 @@ let
     copied and the build script will `cd` into the path that corresponds to `path`.
 
     Type:
-      pointAt :: Path -> Source -> Source
+      focusAt :: Path -> Source -> Source
 
     Example:
       # suppose we have files ./foo.json and ./bar/default.json
@@ -182,7 +182,7 @@ let
       => "/nix/store/pjn...-source/bar/default.json"
       #  ^ exists
 
-      "${sources.pointAt ./bar src}/../foo.json"
+      "${sources.focusAt ./bar src}/../foo.json"
       => "/nix/store/pjn...-source/bar/../foo.json"
       #  ^ exists; notice the store hash is the same
 
@@ -191,21 +191,21 @@ let
       => "/nix/store/ls9...-source/../foo.json"
       #  ^ does not exist (resolves to /nix/store/foo.json)
   */
-  pointAt = path: srcRaw:
+  focusAt = path: srcRaw:
     assert typeOf path == "path";
     let
       orig = toSourceAttributes srcRaw;
       valid =
         if ! pathHasPrefix orig.origSrc path
-        then throw "sources.pointAt: new path is must be a subpath (or self) of the original source directory. But ${toString path} is not a subpath (or self) of ${toString orig.origSrc}"
+        then throw "sources.focusAt: new path is must be a subpath (or self) of the original source directory. But ${toString path} is not a subpath (or self) of ${toString orig.origSrc}"
         else if ! pathExists path
         then
           # We could provide a function that allows this, but it seems to be a
           # bad idea unless we encounter a _good_ use case.
-          throw "sources.pointAt: new path ${toString path} does not exist on the filesystem and would point to a file that doesn't exist in the store. This is usually a mistake."
+          throw "sources.focusAt: new path ${toString path} does not exist on the filesystem and would point to a file that doesn't exist in the store. This is usually a mistake."
         else if ! orig.filter path (pathType path)
         then
-          throw "sources.pointAt: new path ${toString path} is not actually included in the source. Potential causes include an incorrect path, incorrect filter function or a forgotten sources.extend call."
+          throw "sources.focusAt: new path ${toString path} is not actually included in the source. Potential causes include an incorrect path, incorrect filter function or a forgotten sources.extend call."
         else x: x;
     in
       valid (fromSourceAttributes (orig // {
@@ -229,8 +229,8 @@ let
       => "/nix/store/ls9...-source/default.json"
       #  ^ exists, hash is not sensitive to foo.json
 
-      # contrast with pointAt
-      "${sources.pointAt ./bar src}/../foo.json"
+      # contrast with focusAt
+      "${sources.focusAt ./bar src}/../foo.json"
       => "/nix/store/pjn...-source/bar/../foo.json"
       #  ^ exists, hash is sensitive to both file hashes
   */
@@ -493,7 +493,7 @@ in {
     cutAt
     empty
     extend
-    pointAt
+    focusAt
     reparent
     setName
     trace
diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index fdd27e1073e9..fbf125e6475e 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -177,7 +177,7 @@ EOF
 
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
-    pointAt ./. (
+    focusAt ./. (
       extend
         (cleanSource ./src)
         [ ./README.md ]
@@ -190,11 +190,11 @@ dir="$(
 ./src
 ./src/bar.c
 EOF
-) || die "sources.pointAt can change to parent directory"
+) || die "sources.focusAt can change to parent directory"
 
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
-    pointAt ./src (
+    focusAt ./src (
       extend
         ./README.md
         [ (cleanSource ./src) ]
@@ -207,20 +207,20 @@ dir="$(
 ../src
 ../src/bar.c
 EOF
-) || die "sources.pointAt can change to subdirectory"
+) || die "sources.focusAt can change to subdirectory"
 
 
 (
   (
     nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
-      pointAt ./src (
+      focusAt ./src (
         extend
           ./README.md
           [ ./foo.bar ]
       )
       }")' || true
   ) 2>&1 | grep 'is not actually included in the source. Potential causes include an incorrect path, incorrect filter function or a forgotten sources.extend call.' >/dev/null
-) || die "sources.pointAt does not cause accidental inclusion"
+) || die "sources.focusAt does not cause accidental inclusion"
 
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
