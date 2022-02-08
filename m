From: "tgunnoe" <t@gvno.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn2nix: Support for nested yarn workspaces
Date: Tue, 08 Feb 2022 15:12:12 +0000
Message-ID: <158633.patch.58fc3ac5cf19@nixpkgs.nixlore.dev>
In-Reply-To: <158633@nixpkgs.nixlore.dev>
References: <158633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158633/commits/58fc3ac5cf19577f196fe36f8f34e6f7498571c4
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/yarn2nix-moretea/yarn2nix/default.nix        | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
index 81d4a36a869c..ea9f326de3f9 100644
--- a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
+++ b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
@@ -196,7 +196,15 @@ in rec {
     # Path -> PathGlob -> [Path]
     expandGlob = base: glob: expandGlobList base (splitGlob glob);
 
-    packagePaths = lib.concatMap (expandGlob src) packageGlobs;
+    validPackage = path:
+      let
+        packageJSON = path+"/package.json";
+        package = lib.importJSON packageJSON;
+      in
+        builtins.pathExists (path+"/package.json") &&
+        builtins.hasAttr "name" package &&
+        builtins.hasAttr "version" package;
+    packagePaths = builtins.filter validPackage (lib.concatMap (expandGlob src) packageGlobs);
 
     packages = lib.listToAttrs (map (src:
       let
