From: "Adrian Gierakowski" <agierakowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] flattenReferencesGraph: fix use of lib.fileset
Date: Tue, 11 May 2021 17:15:12 +0000
Message-ID: <122608.patch.ba5a5fac7bb6@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608/commits/ba5a5fac7bb68edfb1de329ca037ebe0d4094560
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mentioning non-existent file caused a ci failure: https://github.com/NixOS/nixpkgs/actions/runs/12091053669/job/33718955875?pr=122608
---
 pkgs/by-name/fl/flattenReferencesGraph/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flattenReferencesGraph/package.nix b/pkgs/by-name/fl/flattenReferencesGraph/package.nix
index 49f8b1baacde..9adb9a320e0c 100644
--- a/pkgs/by-name/fl/flattenReferencesGraph/package.nix
+++ b/pkgs/by-name/fl/flattenReferencesGraph/package.nix
@@ -1,7 +1,6 @@
 {
   callPackage,
   lib,
-  nix-gitignore,
   python3Packages,
 }:
 let
@@ -15,7 +14,11 @@ pythonPackages.buildPythonApplication {
 
   src = fileset.toSource {
     root = ./src;
-    fileset = fileset.difference ./src (fileset.maybeMissing ./src/__pycache__);
+    fileset = fileset.unions [
+      ./src/.flake8
+      ./src/flatten_references_graph
+      ./src/setup.py
+    ];
   };
 
   propagatedBuildInputs = with pythonPackages; [
