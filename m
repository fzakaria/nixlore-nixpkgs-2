From: "Mason Mackaman" <masondeanm@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add filterFiles to lib and lib.sources
Date: Thu, 25 Aug 2022 16:07:39 +0000
Message-ID: <188301.patch.dbbfab8382fe@nixpkgs.nixlore.dev>
In-Reply-To: <188301@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301/commits/dbbfab8382fecb3986f9a13fc1be6f742bfd8bae
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  2 +-
 lib/sources.nix | 53 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index e2a93e63ac1f..b1f9bd20699a 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -114,7 +114,7 @@ let
     inherit (self.sources) pathType pathIsDirectory cleanSourceFilter
       cleanSource sourceByRegex sourceFilesBySuffices
       commitIdFromGitRepo cleanSourceWith pathHasContext
-      canCleanSource pathIsRegularFile pathIsGitRepo;
+      canCleanSource pathIsRegularFile pathIsGitRepo filterFiles;
     inherit (self.modules) evalModules setDefaultModuleLocation
       unifyModuleSyntax applyModuleArgsIfFunction mergeModules
       mergeModules' mergeOptionDecls evalOptionValue mergeDefinitions
diff --git a/lib/sources.nix b/lib/sources.nix
index 343449d9a603..36dd4b1e90aa 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -229,6 +229,57 @@ let
 
   canCleanSource = src: src ? _isLibCleanSourceWith || !(pathHasContext (toString src));
 
+  /*
+    Get all files and symlinks that pass a filter function, by scanning
+    directories recursively, unconditionally. Unlike other source filtering
+    functions, this will not include empty directories in the final derivation.
+
+    Type: (String -> Bool) -> sourceLike -> Source
+
+    Example:
+      filterFiles ./. (lib.hasSuffix ".html")
+  */
+  filterFiles = filter: src:
+    let
+      pathToList = path: lib.splitString "/" (builtins.toString path);
+      dirDepth = builtins.length (pathToList src);
+      dropCommon = path: lib.drop dirDepth (pathToList path);
+
+      includedPaths =
+        builtins.filter
+          filter
+          (lib.filesystem.listFilesRecursive src);
+
+      dirs =
+        let
+          f = dir: filter':
+            builtins.foldl'
+              (acc: { name, value }:
+                if value == "directory" then
+                  let recurse = f (dir + "/${name}") filter'; in
+                  if recurse == {}
+                  then acc
+                  else acc // { ${name} = recurse; }
+                else if filter' name then
+                  acc // { ${name} = value; }
+                else
+                  acc
+              )
+              {}
+              (lib.mapAttrsToList lib.nameValuePair (builtins.readDir dir));
+        in
+        f src filter;
+    in
+    cleanSourceWith {
+      inherit src;
+      name = "source";
+
+      filter = path: type:
+        if type == "directory"
+        then lib.hasAttrByPath (dropCommon path) dirs
+        else filter path;
+    };
+
   # -------------------------------------------------------------------------- #
   # Internal functions
   #
@@ -279,6 +330,8 @@ in {
     sourceByRegex
     sourceFilesBySuffices
 
+    filterFiles
+
     trace
     ;
 }
