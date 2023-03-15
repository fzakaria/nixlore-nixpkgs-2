From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] More composability, try out both absolute and subpath versions
Date: Wed, 15 Mar 2023 18:33:17 +0000
Message-ID: <221361.patch.e12b54c641fe@nixpkgs.nixlore.dev>
In-Reply-To: <221361@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361/commits/e12b54c641fe1d082d918b97756f4cd85f87604b
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/lib/sources.nix b/lib/sources.nix
index 22f40aaeaf49..bd9268450c14 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -270,17 +270,26 @@ let
       outPath = builtins.path { inherit filter name; path = origSrc; };
     };
 
-  predicateFilter = { name ? "source", src, predicate }:
+  predicateFilterPath = { src, predicate }:
     let
-      isFiltered = src ? _isLibCleanSourceWith;
-      origSrc = if isFiltered then src.origSrc else src;
-      removeBase = lib.path.subpath.removePrefix (lib.path.deconstructPath origSrc).subpath;
-    in lib.cleanSourceWith {
-      inherit name src;
-      filter = absolutePath: type:
-        assert lib.isString absolutePath;
-        let subpath = removeBase (lib.substring 1 (-1) absolutePath);
-        in predicate { inherit type subpath; };
+      orig = toSourceAttributes src;
+      removeBase = lib.path.subpath.removePrefix (lib.path.deconstructPath orig.origSrc).subpath;
+      toPath = str: lib.path.append orig.origSrc (removeBase (lib.substring 1 (-1) str));
+    in fromSourceAttributes {
+      inherit (orig) name origSrc;
+      filter = pathString: type: predicate { path = toPath pathString; inherit type; }
+        && orig.filter pathString type;
+    };
+
+  predicateFilterSubpath = { src, predicate }:
+    let
+      orig = toSourceAttributes src;
+      removeBase = lib.path.subpath.removePrefix (lib.path.deconstructPath orig.origSrc).subpath;
+      toSubpath = str: removeBase (lib.substring 1 (-1) str);
+    in fromSourceAttributes {
+      inherit (orig) name origSrc;
+      filter = pathString: type: predicate { subpath = toSubpath pathString; inherit type; }
+        && orig.filter pathString type;
     };
 
 in {
@@ -302,6 +311,7 @@ in {
     sourceFilesBySuffices
 
     trace
-    predicateFilter
+    predicateFilterPath
+    predicateFilterSubpath
     ;
 }
