From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodePackages: add allSourceFiles passthru to generated packages
Date: Fri, 01 Jul 2022 21:31:35 +0000
Message-ID: <179845.patch.f3750ac46959@nixpkgs.nixlore.dev>
In-Reply-To: <179845@nixpkgs.nixlore.dev>
References: <179845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179845/commits/f3750ac46959ed728fcd4d4e350e339a6f27e816
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this presents all dependency tarballs as well as the main program
source for easy inspection by tools

in reality this change would need to be made to node2nix upstream as
this is a generated file in nixpkgs
---
 pkgs/development/node-packages/node-env.nix | 22 ++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
index bc1e36628ac8..b4149bffb5db 100644
--- a/pkgs/development/node-packages/node-env.nix
+++ b/pkgs/development/node-packages/node-env.nix
@@ -479,6 +479,8 @@ let
     { name
     , packageName
     , version ? null
+    , src ? null
+    , srcs ? null
     , dependencies ? []
     , buildInputs ? []
     , production ? true
@@ -490,11 +492,12 @@ let
     , dontStrip ? true
     , unpackPhase ? "true"
     , buildPhase ? "true"
+    , passthru ? {}
     , meta ? {}
     , ... }@args:
 
     let
-      extraArgs = removeAttrs args [ "name" "dependencies" "buildInputs" "dontStrip" "dontNpmInstall" "preRebuild" "unpackPhase" "buildPhase" "meta" ];
+      extraArgs = removeAttrs args [ "name" "dependencies" "buildInputs" "dontStrip" "dontNpmInstall" "preRebuild" "unpackPhase" "buildPhase" "passthru" "meta" ];
     in
     stdenv.mkDerivation ({
       name = "${name}${if version == null then "" else "-${version}"}";
@@ -560,12 +563,29 @@ let
         runHook postInstall
       '';
 
+      passthru = {
+        allSourceFiles = (
+          if src != null then {
+            inherit src;
+          } else if srcs != null then (builtins.listToAttrs lib.imap0 (i: item:
+            lib.nameValuePair "srcs.${i}" item
+          ) srcs) else {}
+        ) // (flattenDependenciesSourceFiles dependencies);
+      } // passthru;
+
       meta = {
         # default to Node.js' platforms
         platforms = nodejs.meta.platforms;
       } // meta;
     } // extraArgs);
 
+  flattenDependenciesSourceFiles = let
+    flattenToNameValuePairs = dependencies: lib.concatMap (d:
+      [{ name = "${d.packageName}-${d.version}"; value = d.src; }]
+        ++ (if (d.dependencies or []) == [] then [] else flattenToNameValuePairs d.dependencies)
+    ) dependencies;
+  in dependencies: builtins.listToAttrs (flattenToNameValuePairs dependencies);
+
   # Builds a node environment (a node_modules folder and a set of binaries)
   buildNodeDependencies =
     { name
