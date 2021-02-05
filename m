From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] lib.sources.union: Make private
Date: Fri, 05 Feb 2021 23:28:56 +0000
Message-ID: <112083.patch.984a9dfde1da@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/984a9dfde1da630a74fb41e11f2a48445412b701
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not match the expectations that one may have from a
function named union; specifically, it is not associative due
to handling of the source root.

sources.extend is a better alternative, which does not seem
to imply such a property.
---
 lib/sources.nix      | 16 ++++++++--------
 lib/tests/sources.sh | 30 +++++++++++++++---------------
 2 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index dfd893d439a1..bfe5b9ca2801 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -100,7 +100,7 @@ let
     };
   _filter = fn: src: cleanSourceWith { filter = fn; inherit src; };
 
-  # sources.union : Source -> Source -> Source
+  # (private) sources.union : Source -> Source -> Source
   # sources.union a b
   #
   # Combine the sources such that if a file occurs in a or b, it occurs in the
@@ -117,7 +117,7 @@ let
         if pathHasPrefix l.origSrc r.origSrc
         then x: x
         else
-          throw "sources.union: The right-hand side must be equal to, or a subpath of the left-hand side, but the input ${toString r.origSrc} is not a subpath of ${toString l.origSrc}.";
+          throw "sources.extend: The right-hand side must be equal to, or a subpath of the left-hand side, but the input ${toString r.origSrc} is not a subpath of ${toString l.origSrc}.";
     in valid (
       fromSourceAttributes {
         inherit (l) origSrc;
@@ -142,13 +142,14 @@ let
   # points at the location of `base`.
   extend = base: lib.foldl union base;
 
-  # Identity of sources.union when it comes to the filter function
+  # Almost the identity of sources.extend when it comes to the filter function;
+  # `extend` will always include the nodes that lead up to `path`.
   empty = path: cleanSourceWith { src = path; filter = _: _: false; };
 
   # sources.reparent: Path -> Source -> Source
   # sources.reparent parent source
   #
-  # Change source such that the root is at the parent directory, but include
+  # Change source such that the root is at the `parent` directory, but include
   # nothing except source and the path leading up to it.
   reparent = path: source: union (empty path) source;
 
@@ -316,12 +317,12 @@ let
   # This reflects the behavior of filterSource, which is sensible, composes
   # and provides good performance thanks to early cutoff.
   #
-  # This invariant is useful in a function like sources.union, which sometimes
+  # This invariant is useful in a function like sources.extend, which sometimes
   # queries subpaths of excluded paths.
   #
   enforceSubpathInvariant = src:
-    # Avoid memoization if the source claims to satisfy. Helps with chains of
-    # nested sources.union calls.
+    # Avoid memoization if the source claims to satisfy. Helps with performance
+    # of nested sources.union calls, compared to plain `memoizeSource`.
     if src ? satisfiesSubpathInvariant && src.satisfiesSubpathInvariant
     then src
     else memoizeSource src;
@@ -390,7 +391,6 @@ in {
     reparent
     setName
     trace
-    union
     ;
   filter = _filter;
 }
diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index 115c012406a6..70633c61f368 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -72,7 +72,7 @@ touch "$work"/src/{bar.c,bar.o}
 
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
-    union (empty ./.) ./src
+    extend (empty ./.) [ ./src ]
   }")')"
 (cd "$dir"; find .) | sort -f | diff -U10 - <(cat <<EOF
 .
@@ -80,26 +80,26 @@ dir="$(
 ./src/bar.c
 ./src/bar.o
 EOF
-) || die "sources.union: basic"
+) || die "sources.extend: basic"
 
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
-    union (empty ./.) (cleanSource ./src)
+    extend (empty ./.) [ (cleanSource ./src) ]
   }")')"
 (cd "$dir"; find .) | sort -f | diff -U10 - <(cat <<EOF
 .
 ./src
 ./src/bar.c
 EOF
-) || die "sources.union: filtered rhs"
+) || die "sources.extend: filtered rhs"
 
 
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
-    union
+    extend
       (cleanSourceWith { src = cleanSource ./.;
                          filter = path: type: baseNameOf path != "src"; })
-      ./src
+      [ ./src ]
   }")'
 )"
 (cd "$dir"; find .) | sort -f | diff -U10 - <(cat <<EOF
@@ -110,15 +110,15 @@ dir="$(
 ./src/bar.c
 ./src/bar.o
 EOF
-) || die "sources.union: filtered lhs"
+) || die "sources.extend: filtered lhs"
 
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
-    union 
+    extend
       (cleanSourceWith { src = cleanSource ./.;
                          filter = path: type: baseNameOf path != "src"; })
-      (cleanSourceWith { src = ./src; 
-                         filter = path: type: !hasSuffix ".c" path; })
+      [ (cleanSourceWith { src = ./src;
+                         filter = path: type: !hasSuffix ".c" path; }) ]
   }")'
 )"
 (cd "$dir"; find .) | sort -f | diff -U10 - <(cat <<EOF
@@ -128,16 +128,16 @@ dir="$(
 ./src
 ./src/bar.o
 EOF
-) || die "sources.union: lhs filter doesn't influence rhs files"
+) || die "sources.extend: lhs filter doesn't influence rhs files"
 
 
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
-    union
+    extend
       (cleanSourceWith { src = reparent ./. ./src;
                          filter = path: type: !hasSuffix ".c" path; })
-      (cleanSourceWith { src = cleanSource ./.;
-                         filter = path: type: baseNameOf path != "src"; })
+      [ (cleanSourceWith { src = cleanSource ./.;
+                         filter = path: type: baseNameOf path != "src"; }) ]
   }")'
 )"
 (cd "$dir"; find .) | sort -f | diff -U10 - <(cat <<EOF
@@ -147,7 +147,7 @@ dir="$(
 ./src
 ./src/bar.o
 EOF
-) || die "sources.union: rhs filter doesn't influence lhs files"
+) || die "sources.extend: rhs filter doesn't influence lhs files"
 
 dir="$(nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
   setName "anna" (cleanSource ./.)
