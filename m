From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pbr: add setuptools dependency
Date: Wed, 04 Aug 2021 05:12:02 +0000
Message-ID: <132620.patch.2a3519d38e62@nixpkgs.nixlore.dev>
In-Reply-To: <132620@nixpkgs.nixlore.dev>
References: <132620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132620/commits/2a3519d38e624a8108e7f5d3970f9dc4fc5d2b83
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pbr doesn't list any explicit requirements, but it actually requires
setuptools (for pkg_resources).
Ref:
* https://bugs.launchpad.net/pbr/+bug/1868899
* https://opendev.org/openstack/pbr/src/tag/5.6.0/pbr/version.py#L439

(cherry picked from commit 21d70a8301b2ee5c063ca953aa6748d554301ef8)
---
 pkgs/development/python-modules/pbr/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
index 9ce3d72a20d9..9c69e2fea544 100644
--- a/pkgs/development/python-modules/pbr/default.nix
+++ b/pkgs/development/python-modules/pbr/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchPypi, setuptools }:
 
 buildPythonPackage rec {
   pname = "pbr";
@@ -9,8 +9,11 @@ buildPythonPackage rec {
     sha256 = "42df03e7797b796625b1029c0400279c7c34fd7df24a7d7818a1abb5b38710dd";
   };
 
+  propagatedBuildInputs = [ setuptools ];
+
   # circular dependencies with fixtures
   doCheck = false;
+  pythonImportsCheck = [ "pbr" ];
 
   meta = with lib; {
     homepage = "http://docs.openstack.org/developer/pbr/";
