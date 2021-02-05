From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] lib.sources.getOriginalFocusPath: init
Date: Fri, 05 Feb 2021 23:29:08 +0000
Message-ID: <112083.patch.eff13440a4f7@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/eff13440a4f73877a36e2a5d21bfe61d6b2080ef
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix      | 25 +++++++++++++++++++++++++
 lib/tests/sources.sh | 25 +++++++++++++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index f4e9bac8fa39..ad95749860af 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -212,6 +212,27 @@ let
         subpath = absolutePathComponentsBetween orig.origSrc path;
        }));
 
+  /*
+    Returns the original path that is copied and returned by `"${src}"`.
+    This may be a subpath of a store path, for example when `src` was created
+    with `focusAt` or `extend`.
+
+    Type: sourceLike -> Path
+
+    Example:
+
+      getOriginalFocusPath
+        (extend
+          (cleanSource ./src)
+          [ ./README.md ]
+        )
+      == ./src
+   */
+  getOriginalFocusPath = srcRaw:
+    let
+      srcAttrs = toSourceAttributes srcRaw;
+    in srcAttrs.origSrc + "${concatMapStrings (x: "/${x}") srcAttrs.subpath}";
+
   /*
     Produces a source that starts at `path` and only contains nodes that are in `src`.
 
@@ -490,6 +511,7 @@ in {
   # part of the interface meant to be referenced as source.* or localized
   # let inherit.
   inherit
+    # combinators
     cutAt
     empty
     extend
@@ -497,6 +519,9 @@ in {
     reparent
     setName
     trace
+
+    # getters
+    getOriginalFocusPath
     ;
 
   /*
diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index fbf125e6475e..8584c4c56505 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -192,6 +192,31 @@ dir="$(
 EOF
 ) || die "sources.focusAt can change to parent directory"
 
+bool="$(
+  nix eval --raw '(with import <nixpkgs/lib>; with sources; "${boolToString (
+     getOriginalFocusPath (
+      focusAt ./. (
+        extend
+          (cleanSource ./src)
+          [ ./README.md ]
+      )
+    ) == ./.
+  )}")'
+)"
+[[ true == "$bool" ]] || die "getOriginalFocusPath example 1"
+
+bool="$(
+  nix eval --raw '(with import <nixpkgs/lib>; with sources; "${boolToString (
+    getOriginalFocusPath (
+      (extend
+        (cleanSource ./src)
+        [ ./README.md ]
+      )
+    ) == ./src
+  )}")'
+)"
+[[ true == "$bool" ]] || die "getOriginalFocusPath example 2"
+
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
     focusAt ./src (
