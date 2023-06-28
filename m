From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyprecice: Fix building by adding pkgconfig as input
Date: Wed, 28 Jun 2023 14:01:48 +0000
Message-ID: <240345.patch.55fa42b724f8@nixpkgs.nixlore.dev>
In-Reply-To: <240345@nixpkgs.nixlore.dev>
References: <240345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240345/commits/55fa42b724f8a83e78c0912f963fb566ec4b13a1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd8962162ac21be59fc3a05fb6a250eeab6b2bec)
---
 pkgs/development/python-modules/pyprecice/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
index 0f82bf1a4e54..b6e52d675485 100644
--- a/pkgs/development/python-modules/pyprecice/default.nix
+++ b/pkgs/development/python-modules/pyprecice/default.nix
@@ -5,6 +5,7 @@
 , mpi4py
 , numpy
 , precice
+, pkgconfig
 , pythonOlder
 }:
 
@@ -24,6 +25,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cython
+    pkgconfig
   ];
 
   propagatedBuildInputs = [
