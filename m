From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] lib.sources.cutAt: init
Date: Fri, 05 Feb 2021 23:28:58 +0000
Message-ID: <112083.patch.d8e53d072697@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/d8e53d072697f86aca9a562a3a5854f362986afb
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix      | 28 ++++++++++++++++++++++++++++
 lib/tests/sources.sh | 16 ++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index 6673df3eb8ae..7f4c34ccd3b6 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -177,6 +177,33 @@ let
         satisfiesSubpathInvariant = orig.satisfiesSubpathInvariant or false;
       });
 
+  # cutAt : Path -> Source -> Source
+  # cutAt path source
+  #
+  # Produces a source that starts at `path` and only contains nodes that are in `source`.
+  cutAt = path: src:
+    let
+      orig = toSourceAttributes src;
+      valid =
+        if ! pathHasPrefix orig.origSrc path
+        then throw "sources.cutAt: new source root must be a subpath (or self) of the original source directory. But ${toString path} is not a subpath (or self) of ${toString orig.origSrc}"
+        else if ! pathExists path
+        then
+          throw "sources.cutAt: new source root ${toString path} does not exist."
+        else if ! orig.filter path (pathType path)
+        then
+          throw "sources.cutAt: new path ${toString path} is not actually included in the source. Potential causes include an incorrect path, incorrect filter function or a forgotten sources.extend call."
+        else x: x;
+    in
+      valid (
+        fromSourceAttributes (orig // {
+          origSrc = path;
+          subpath = [];
+        })
+      ) // {
+        satisfiesSubpathInvariant = orig.satisfiesSubpathInvariant or false;
+      };
+
   # sources.reparent: Path -> Source -> Source
   # sources.reparent parent source
   #
@@ -424,6 +451,7 @@ in {
   # part of the interface meant to be referenced as source.* or localized
   # let inherit.
   inherit
+    cutAt
     empty
     extend
     pointAt
diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index cdf4545d202f..5d00f3532d46 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -212,6 +212,22 @@ EOF
   ) 2>&1 | grep 'is not actually included in the source. Potential causes include an incorrect path, incorrect filter function or a forgotten sources.extend call.' >/dev/null
 ) || die "sources.pointAt does not cause accidental inclusion"
 
+dir="$(
+  nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
+    cutAt ./src (
+      extend
+        ./README.md
+        [ (cleanSource ./src) ]
+    )
+  }")'
+)"
+(cd "$dir" && find .) | sort -f | diff -U10 - <(cat <<EOF
+.
+./bar.c
+EOF
+) || die "sources.cutAt only includes part of the tree"
+(echo "$dir" | grep -- '-source$' >/dev/null) || die "sources.cutAt produces a plain store path; not a subpath of a store path"
+
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
     extend
