From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] lib.sources.getSubpath: init
Date: Fri, 05 Feb 2021 23:29:09 +0000
Message-ID: <112083.patch.28e83711a9de@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/28e83711a9de297811c88075e8421abbdf856ecc
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix      | 26 ++++++++++++++++++++++++++
 lib/tests/sources.sh | 24 ++++++++++++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index ad95749860af..045fc9644b3e 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -16,6 +16,7 @@ let
     attrByPath
     boolToString
     concatMapStrings
+    concatStringsSep
     filter
     getAttr
     head
@@ -233,6 +234,30 @@ let
       srcAttrs = toSourceAttributes srcRaw;
     in srcAttrs.origSrc + "${concatMapStrings (x: "/${x}") srcAttrs.subpath}";
 
+  /*
+    Returns the part of the path of `"${src}"` that is inside the store path
+    that is created for it.
+    This returns the empty string when `src` does not include any files or
+    directories outside of itself.
+
+    Type: sourceLike -> Path
+
+    Example:
+
+      getSubpath
+        (extend
+          (cleanSource ./css)
+          [ ../common.mk ]
+        )
+      == "resources/css"
+      #   ^ assuming the directory containing
+      # this expression is named `resources`.
+   */
+  getSubpath = srcRaw:
+    let
+      srcAttrs = toSourceAttributes srcRaw;
+    in
+      lib.concatStringsSep "/" srcAttrs.subpath;
   /*
     Produces a source that starts at `path` and only contains nodes that are in `src`.
 
@@ -522,6 +547,7 @@ in {
 
     # getters
     getOriginalFocusPath
+    getSubpath
     ;
 
   /*
diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index 8584c4c56505..9e1f3c060b3d 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -217,6 +217,30 @@ bool="$(
 )"
 [[ true == "$bool" ]] || die "getOriginalFocusPath example 2"
 
+string="$(
+  nix eval --raw '(with import <nixpkgs/lib>; with sources; "${boolToString (
+    getSubpath (
+      (extend
+        (cleanSource ./src)
+        [ ./README.md ]
+      )
+    ) == "src"
+  )}")'
+)"
+[[ true == "$string" ]] || die "getSubpath example 1"
+
+string="$(
+  nix eval --raw '(with import <nixpkgs/lib>; with sources; "${boolToString (
+    getSubpath (
+      (extend
+        ./README.md
+        [ (cleanSource ./src) ]
+      )
+    ) == "README.md"
+  )}")'
+)"
+[[ true == "$string" ]] || die "getSubpath example 2"
+
 dir="$(
   nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
     focusAt ./src (
