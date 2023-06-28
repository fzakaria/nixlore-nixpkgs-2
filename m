From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyprecice: Fix building by adding pkgconfig as input
Date: Wed, 28 Jun 2023 12:41:04 +0000
Message-ID: <240330.patch.fd8962162ac2@nixpkgs.nixlore.dev>
In-Reply-To: <240330@nixpkgs.nixlore.dev>
References: <240330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240330/commits/fd8962162ac21be59fc3a05fb6a250eeab6b2bec
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
