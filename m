From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] lib.sources.union: init
Date: Fri, 05 Feb 2021 23:28:53 +0000
Message-ID: <112083.patch.452eaf39d6c4@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/452eaf39d6c4f6f7adbd02a97d839fefb65256c0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix      | 123 ++++++++++++++++++++++++++++++++++++++++++-
 lib/tests/sources.sh |  82 +++++++++++++++++++++++++++++
 2 files changed, 203 insertions(+), 2 deletions(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index fe6595278678..4137a01515d2 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -12,13 +12,20 @@ let
     tryEval
     ;
   inherit (lib)
+    attrByPath
     boolToString
     filter
     getAttr
     isString
+    mapAttrs
     pathExists
     readFile
     ;
+  inherit (lib.filesystem)
+    pathHasPrefix
+    pathIntersects
+    absolutePathComponentsBetween
+    ;
 
   # Returns the type of a path: regular (for file), symlink, or directory
   pathType = p: getAttr (baseNameOf p) (readDir (dirOf p));
@@ -91,6 +98,51 @@ let
       name = if name != null then name else orig.name;
     };
 
+  # sources.union : Source -> Source -> Source
+  # sources.union a b
+  #
+  # Combine the sources such that if a file occurs in a or b, it occurs in the
+  # sources.union a b.
+  #
+  # The root of union a b will be equal that of a.
+  # The root of b in union a b must be within the original source of a
+  # and will be present in union a b.
+  union = left: right:
+    let
+      l = toSourceAttributes (enforceSubpathInvariant left);
+      r = toSourceAttributes (enforceSubpathInvariant right);
+      valid =
+        if pathHasPrefix l.origSrc r.origSrc
+        then x: x
+        else
+          throw "sources.union: The right-hand side must be equal to, or a subpath of the left-hand side, but the input ${toString r.origSrc} is not a subpath of ${toString l.origSrc}.";
+    in valid (
+      fromSourceAttributes {
+        inherit (l) origSrc;
+        # TODO rule out filters that exclude a parent
+        filter = path: type:
+          l.filter path type                # path is in l
+            || pathHasPrefix path r.origSrc # path leads up to r (always include because r.filter may not support paths above r.origSrc)
+            || (                            # path is in r
+              pathHasPrefix r.origSrc path
+                && r.filter path type
+            );
+        name = "source";
+      } // {
+        satisfiesSubpathInvariant = true;
+      }
+    );
+
+  # Identity of sources.union when it comes to the filter function
+  empty = path: cleanSourceWith { src = path; filter = _: _: false; };
+
+  # sources.reparent: Path -> Source -> Source
+  # sources.reparent parent source
+  #
+  # Change source such that the root is at the parent directory, but include
+  # nothing except source and the path leading up to it.
+  reparent = path: source: union (empty path) source;
+
   /*
     Add logging to a source, for troubleshooting the filtering behavior.
     Type:
@@ -214,7 +266,7 @@ let
   # Internal functions
   #
 
-  # toSourceAttributes : sourceLike -> SourceAttrs
+  # (private) toSourceAttributes : sourceLike -> SourceAttrs
   #
   # Convert any source-like object into a simple, singular representation.
   # We don't expose this representation in order to avoid having a fifth path-
@@ -232,7 +284,7 @@ let
       name = if isFiltered then src.name else "source";
     };
 
-  # fromSourceAttributes : SourceAttrs -> Source
+  # (private) fromSourceAttributes : SourceAttrs -> Source
   #
   # Inverse of toSourceAttributes for Source objects.
   fromSourceAttributes = { origSrc, filter, name }:
@@ -242,6 +294,70 @@ let
       outPath = builtins.path { inherit filter name; path = origSrc; };
     };
 
+  # (private) enforceSubpathInvariant : Source -> Source
+  #
+  # Enforces
+  #
+  #   forall source, a, b.
+  #   pathHasPrefix source.origSrc a -> source.filter (a + "/${b}") x -> source.filter a x
+  #
+  # which means filter only returns true for paths whose ancestry up to
+  # origSrc is also included.
+  #
+  # This reflects the behavior of filterSource, which is sensible, composes
+  # and provides good performance thanks to early cutoff.
+  #
+  # This invariant is useful in a function like sources.union, which sometimes
+  # queries subpaths of excluded paths.
+  #
+  enforceSubpathInvariant = src:
+    # Avoid memoization if the source claims to satisfy. Helps with chains of
+    # nested sources.union calls.
+    if src ? satisfiesSubpathInvariant && src.satisfiesSubpathInvariant
+    then src
+    else memoizeSource src;
+
+  # (private) memoizeSource : Source -> Source
+  #
+  # Does the work of enforcing the subpath invariant, while avoiding recomputation.
+  #
+  # See enforceSubpathInvariant
+  memoizeSource = src:
+    let
+      attrs = toSourceAttributes src;
+    in
+      if src?memoized && src.memoized
+      then src
+      else
+        fromSourceAttributes (attrs // {
+          filter = memoizeSourceFilter attrs.origSrc attrs.filter;
+        }) // {
+          memoized = true;
+          satisfiesSubpathInvariant = true;
+        };
+
+  # See memoizeSource
+  memoizeSourceFilter = origSrc: fn:
+    let
+      makeTree = dir:
+        mapAttrs (key: type:
+          let
+            path' = dir + "/${key}";
+          in
+            if fn path' type
+            then
+              if type == "directory"
+              then makeTree path'
+              else true
+            else false
+         ) (builtins.readDir dir);
+
+      # This is where the memoization happens
+      tree = makeTree origSrc;
+    in
+      path: _type:
+        attrByPath (absolutePathComponentsBetween origSrc path) false tree != false;
+
 in {
   inherit
     pathType
@@ -260,7 +376,10 @@ in {
     sourceByRegex
     sourceFilesBySuffices
 
+    empty
+    reparent
     setName
     trace
+    union
     ;
 }
diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index c50db11337c0..8dc429d9a1c9 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -56,6 +56,88 @@ dir="$(nix eval --raw '(with import <nixpkgs/lib>; "${
 EOF
 ) || die "cleanSourceWith + cleanSource"
 
+mkdir -p "$work"/src
+touch "$work"/src/{bar.c,bar.o}
+
+dir="$(
+  nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
+    union (empty ./.) ./src
+  }")')"
+(cd "$dir"; find .) | sort -f | diff -U10 - <(cat <<EOF
+.
+./src
+./src/bar.c
+./src/bar.o
+EOF
+) || die "sources.union: basic"
+
+dir="$(
+  nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
+    union (empty ./.) (cleanSource ./src)
+  }")')"
+(cd "$dir"; find .) | sort -f | diff -U10 - <(cat <<EOF
+.
+./src
+./src/bar.c
+EOF
+) || die "sources.union: filtered rhs"
+
+
+dir="$(
+  nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
+    union
+      (cleanSourceWith { src = cleanSource ./.;
+                         filter = path: type: baseNameOf path != "src"; })
+      ./src
+  }")'
+)"
+(cd "$dir"; find .) | sort -f | diff -U10 - <(cat <<EOF
+.
+./foo.bar
+./README.md
+./src
+./src/bar.c
+./src/bar.o
+EOF
+) || die "sources.union: filtered lhs"
+
+dir="$(
+  nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
+    union 
+      (cleanSourceWith { src = cleanSource ./.;
+                         filter = path: type: baseNameOf path != "src"; })
+      (cleanSourceWith { src = ./src; 
+                         filter = path: type: !hasSuffix ".c" path; })
+  }")'
+)"
+(cd "$dir"; find .) | sort -f | diff -U10 - <(cat <<EOF
+.
+./foo.bar
+./README.md
+./src
+./src/bar.o
+EOF
+) || die "sources.union: lhs filter doesn't influence rhs files"
+
+
+dir="$(
+  nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
+    union
+      (cleanSourceWith { src = reparent ./. ./src;
+                         filter = path: type: !hasSuffix ".c" path; })
+      (cleanSourceWith { src = cleanSource ./.;
+                         filter = path: type: baseNameOf path != "src"; })
+  }")'
+)"
+(cd "$dir"; find .) | sort -f | diff -U10 - <(cat <<EOF
+.
+./foo.bar
+./README.md
+./src
+./src/bar.o
+EOF
+) || die "sources.union: rhs filter doesn't influence lhs files"
+
 dir="$(nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
   setName "anna" (cleanSource ./.)
 }")')"
