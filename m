From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] WIP: lib.sources.predicateFilter
Date: Wed, 15 Mar 2023 18:33:16 +0000
Message-ID: <221361.patch.81dae567b919@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361/commits/81dae567b9193d1a9ffe234b8b0c9f5ba0a57c4d
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A filter function that works on subpaths instead of absolute paths, also
works for lazy paths
---
 lib/path/default.nix | 59 ++++++++++++++++++++++++++++++++++++++++++++
 lib/sources.nix      | 14 +++++++++++
 2 files changed, 73 insertions(+)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index a4a08668ae62..35dfad33f0f7 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -18,6 +18,8 @@ let
     all
     concatMap
     foldl'
+    take
+    drop
     ;
 
   inherit (lib.strings)
@@ -100,8 +102,29 @@ let
     # An empty string is not a valid relative path, so we need to return a `.` when we have no components
     (if components == [] then "." else concatStringsSep "/" components);
 
+  # Deconstruct a path value type into:
+  # - root: The filesystem root of the path, generally `/`
+  # - components: All the path's components
+  #
+  # This is similar to `splitString "/" (toString path)` but safer
+  # because it can distinguish different filesystem roots
+  deconstructPath =
+    let
+      recurse = components: path:
+        # If the parent of a path is the path itself, then it's a filesystem root
+        if path == dirOf path then { root = path; inherit components; }
+        else recurse ([ (baseNameOf path) ] ++ components) (dirOf path);
+    in recurse [];
+
 in /* No rec! Add dependencies on this file at the top. */ {
 
+  deconstructPath = path:
+    let deconstructed = deconstructPath path;
+    in {
+      root = deconstructed.root;
+      subpath = joinRelPath deconstructed.components;
+    };
+
   /* Append a subpath string to a path.
 
     Like `path + ("/" + string)` but safer, because it errors instead of returning potentially surprising results.
@@ -348,4 +371,40 @@ in /* No rec! Add dependencies on this file at the top. */ {
           ${subpathInvalidReason subpath}'';
     joinRelPath (splitRelPath subpath);
 
+  subpath.hasPrefix =
+    prefix:
+    assert assertMsg (isValid prefix) ''
+      lib.path.subpath.hasPrefix: The first argument is not a valid subpath string:
+          ${subpathInvalidReason prefix}'';
+    let
+      splitPrefix = splitRelPath prefix;
+      prefixLength = length splitPrefix;
+    in
+      subpath:
+      assert assertMsg (isValid subpath) ''
+        lib.path.subpath.hasPrefix: The second argument is not a valid subpath string:
+            ${subpathInvalidReason subpath}'';
+      take prefixLength (splitRelPath subpath) == splitPrefix;
+
+  subpath.removePrefix =
+    prefix:
+    assert assertMsg (isValid prefix) ''
+      lib.path.subpath.removePrefix: The first argument is not a valid subpath string:
+          ${subpathInvalidReason prefix}'';
+    let
+      splitPrefix = splitRelPath prefix;
+      prefixLength = length splitPrefix;
+    in
+      subpath:
+      assert assertMsg (isValid subpath) ''
+        lib.path.subpath.removePrefix: The second argument is not a valid subpath string:
+            ${subpathInvalidReason subpath}'';
+      let
+        splitSubpath = splitRelPath subpath;
+      in
+        if take prefixLength splitSubpath == splitPrefix
+        then joinRelPath (drop prefixLength splitSubpath)
+        else throw ''
+          lib.path.subpath.removePrefix: The first argument (${prefix}) is not a subpath prefix of the second argument (${subpath})'';
+
 }
diff --git a/lib/sources.nix b/lib/sources.nix
index 3ad7dc633554..22f40aaeaf49 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -270,6 +270,19 @@ let
       outPath = builtins.path { inherit filter name; path = origSrc; };
     };
 
+  predicateFilter = { name ? "source", src, predicate }:
+    let
+      isFiltered = src ? _isLibCleanSourceWith;
+      origSrc = if isFiltered then src.origSrc else src;
+      removeBase = lib.path.subpath.removePrefix (lib.path.deconstructPath origSrc).subpath;
+    in lib.cleanSourceWith {
+      inherit name src;
+      filter = absolutePath: type:
+        assert lib.isString absolutePath;
+        let subpath = removeBase (lib.substring 1 (-1) absolutePath);
+        in predicate { inherit type subpath; };
+    };
+
 in {
   inherit
     pathType
@@ -289,5 +302,6 @@ in {
     sourceFilesBySuffices
 
     trace
+    predicateFilter
     ;
 }
