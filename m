From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] lib.sources: Always validate paths
Date: Fri, 05 Feb 2021 23:29:02 +0000
Message-ID: <112083.patch.231ae3b4e5fc@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/231ae3b4e5fcb1e1830a8407540b030349d103ce
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix      | 38 ++++++++++++++++++++++++++++----------
 lib/tests/sources.sh |  9 +++++++++
 2 files changed, 37 insertions(+), 10 deletions(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index 80e4512badd2..f39e66ae48b9 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -10,6 +10,7 @@ let
     split
     storeDir
     tryEval
+    typeOf
     ;
   inherit (lib)
     attrByPath
@@ -418,16 +419,33 @@ let
   # (Existing ones being: paths, strings, sources and x//{outPath})
   # So instead of exposing internals, we build a library of combinator functions.
   toSourceAttributes = src:
-    let
-      isFiltered = src ? _isLibCleanSourceWith;
-    in
-    {
-      # The original path
-      origSrc = if isFiltered then src.origSrc else src;
-      filter = if isFiltered then src.filter else _: _: true;
-      name = if isFiltered then src.name else "source";
-      subpath = if isFiltered then src.subpath else [];
-    };
+    if src ? _isLibCleanSourceWith
+    then {
+      inherit (src) origSrc filter name subpath;
+    }
+    else if typeOf src == "path" then
+      if builtins.pathExists src
+      then {
+        origSrc = src;
+        filter = _: _: true;
+        name = "source";
+        subpath = [];
+      }
+      else throw ''
+        Path does not exist while attempting to construct a source.
+        path: ${toString src}''
+    else if typeOf src == "string" then
+      if pathHasContext src then
+        throw ''
+          Path may require a build while attempting to construct a source.
+          Using a build output like this is usually a bad idea because it blocks
+          the evaluation process for the duration of the build. It's often better
+          to filter built "sources" in a derivation than in an expression.
+          path string: ${src}''
+      else
+        toSourceAttributes (/. + src)
+    else
+      throw "A value of type ${typeOf src} can not be automatically converted to a source.";
 
   # (private) fromSourceAttributes : SourceAttrs -> Source
   #
diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index 5d00f3532d46..478f719bf02a 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -251,4 +251,13 @@ dir="$(nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
 }")')"
 echo $dir | grep -- -anna >/dev/null || die "setName"
 
+{
+  (
+    nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
+      extend ./. [ ./does-not-exist ]
+    }")' || true
+  ) 2>&1 | grep 'error: Path does not exist while attempting to construct a source.' >/dev/null
+} || die "non-existing paths are an error, even when used lazily in, say, extend's list argument."
+echo $dir | grep -- -anna >/dev/null || die "setName"
+
 echo >&2 tests ok
