From: "Jonathan Ringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.pbr: add setuptools dependency"
Date: Wed, 04 Aug 2021 04:56:00 +0000
Message-ID: <132618.patch.e5c8c8d594d2@nixpkgs.nixlore.dev>
In-Reply-To: <132618@nixpkgs.nixlore.dev>
References: <132618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132618/commits/e5c8c8d594d2c63de01d41fb091d37b81c175ea1
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 21d70a8301b2ee5c063ca953aa6748d554301ef8.
---
 pkgs/development/python-modules/pbr/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
index 9c69e2fea544..9ce3d72a20d9 100644
--- a/pkgs/development/python-modules/pbr/default.nix
+++ b/pkgs/development/python-modules/pbr/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, setuptools }:
+{ lib, buildPythonPackage, fetchPypi }:
 
 buildPythonPackage rec {
   pname = "pbr";
@@ -9,11 +9,8 @@ buildPythonPackage rec {
     sha256 = "42df03e7797b796625b1029c0400279c7c34fd7df24a7d7818a1abb5b38710dd";
   };
 
-  propagatedBuildInputs = [ setuptools ];
-
   # circular dependencies with fixtures
   doCheck = false;
-  pythonImportsCheck = [ "pbr" ];
 
   meta = with lib; {
     homepage = "http://docs.openstack.org/developer/pbr/";
