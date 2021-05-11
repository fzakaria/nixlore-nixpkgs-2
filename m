From: "Adrian Gierakowski" <agierakowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] flattenReferencesGraph: use lib.fileset instead of gitignoreSource
Date: Tue, 11 May 2021 17:15:11 +0000
Message-ID: <122608.patch.9ae0f7757760@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608/commits/9ae0f7757760d269c0f3865aed98a3dfaafd6d3d
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flattenReferencesGraph/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flattenReferencesGraph/package.nix b/pkgs/by-name/fl/flattenReferencesGraph/package.nix
index c3c7edb17609..49f8b1baacde 100644
--- a/pkgs/by-name/fl/flattenReferencesGraph/package.nix
+++ b/pkgs/by-name/fl/flattenReferencesGraph/package.nix
@@ -1,19 +1,22 @@
 {
   callPackage,
+  lib,
   nix-gitignore,
   python3Packages,
 }:
 let
+  inherit (lib) fileset;
   helpers = callPackage ./helpers.nix { };
   pythonPackages = python3Packages;
-
 in
 pythonPackages.buildPythonApplication {
   version = "0.1.0";
   pname = "flatten-references-graph";
 
-  # Note: this uses only ./src/.gitignore
-  src = nix-gitignore.gitignoreSource [ ] ./src;
+  src = fileset.toSource {
+    root = ./src;
+    fileset = fileset.difference ./src (fileset.maybeMissing ./src/__pycache__);
+  };
 
   propagatedBuildInputs = with pythonPackages; [
     igraph
