From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lib/strings: add `lookupPrefix`
Date: Thu, 01 Dec 2022 20:43:17 +0000
Message-ID: <203994.patch.5fa06d9f8821@nixpkgs.nixlore.dev>
In-Reply-To: <203994@nixpkgs.nixlore.dev>
References: <203994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203994/commits/5fa06d9f88210008b59645c7942ad2d320f4a113
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A generic function to convert a path into a documentation-friendly
{path, source, url} triple based on a list of file sources.
---
 lib/default.nix    |  2 +-
 lib/sources.nix    |  2 +-
 lib/strings.nix    | 34 ++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 10 ++++++++++
 4 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index cc4bedc5869b..c567873aa0f5 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -100,7 +100,7 @@ let
       escapeRegex escapeXML replaceChars lowerChars
       upperChars toLower toUpper addContextFrom splitString
       removePrefix removeSuffix versionOlder versionAtLeast
-      getName getVersion
+      nixpkgsSource getName getVersion
       nameFromURL enableFeature enableFeatureAs withFeature
       withFeatureAs fixedWidthString fixedWidthNumber isStorePath
       toInt toIntBase10 readPathsFromFile fileContents;
diff --git a/lib/sources.nix b/lib/sources.nix
index 3ad7dc633554..2daae8353f2b 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -132,7 +132,7 @@ let
   /*
     Filter sources by a list of regular expressions.
 
-    Example: src = sourceByRegex ./my-subproject [".*\.py$" "^database.sql$"]
+    Example: src = sourceByRegex ./my-subproject [".*\\.py" "database.sql"]
   */
   sourceByRegex = src: regexes:
     let
diff --git a/lib/strings.nix b/lib/strings.nix
index b5f5a4d9060b..07bf17f56c6f 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -589,6 +589,40 @@ rec {
       else
         str;
 
+  /* Looks up a path's prefix in a list of sources. Each source is an attribute set of the type
+
+         { name : string; root : string or path; mkUrl : optional (string -> string); }
+
+     If the path is found under one of the sources' `root`, then the returned attrset has `source`
+     set to the source's `name`, `path` set to the subpath under `root` (with a leading slash trimmed),
+     and `url` optionally set by calling `mkUrl path`. The first matching source is used.
+
+     If no source matches, the returned attrset only contains the original path.
+
+     Type: (list of {name, root, extraAttrs?}) -> (string or path) -> {path, source?, ...}
+
+     Example:
+       lookupPrefix [ nixpkgsSource ] ./strings.nix
+       => { path = "lib/strings.nix"; source = "nixpkgs"; url = "https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix"; }
+       lookupPrefix [ nixpkgsSource ] "/foo/bar"
+       => { path = "/foo/bar"; }
+  */
+  lookupPrefix = sources: path:
+    let p = toString path; in
+    lib.foldr ({ root, name, mkUrl ? null }: default:
+      let r = toString root; in
+      if hasPrefix (r + "/") p || p == r then
+        let subpath = removePrefix "/" (removePrefix r p); in
+        { source = name; path = subpath; }
+        // lib.optionalAttrs (mkUrl != null) { url = mkUrl subpath; }
+      else default
+    ) { path = p; } sources;
+  nixpkgsSource = {
+    name = "nixpkgs";
+    root = ../.;
+    mkUrl = path: "https://github.com/NixOS/nixpkgs/blob/${lib.trivial.manualRevision}/${path}";
+  };
+
   /* Return true if string v1 denotes a version older than v2.
 
      Example:
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 91078e37bc21..4c18ad10d5ec 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -312,6 +312,16 @@ runTests {
     expected = true;
   };
 
+  testLookupPrefixMatch = {
+    expr = strings.lookupPrefix [ nixpkgsSource (nixpkgsSource // { name = "ignored"; }) ] ../strings.nix;
+    expected = { path = "lib/strings.nix"; source = "nixpkgs"; url = "https://github.com/NixOS/nixpkgs/blob/${trivial.manualRevision}/lib/strings.nix"; };
+  };
+
+  testLookupPrefixNoMatch = {
+    expr = strings.lookupPrefix [ nixpkgsSource ] "/foo/bar";
+    expected = { path = "/foo/bar"; };
+  };
+
   testNormalizePath = {
     expr = strings.normalizePath "//a/b//c////d/";
     expected = "/a/b/c/d/";
