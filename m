From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.lupa: disable on unsupported Python releases
Date: Tue, 04 Apr 2023 13:39:25 +0000
Message-ID: <224657.patch.a32219871ee0@nixpkgs.nixlore.dev>
In-Reply-To: <224657@nixpkgs.nixlore.dev>
References: <224657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224657/commits/a32219871ee0044f8cf033fbeb9506304deb9867
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
---
 pkgs/development/python-modules/lupa/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lupa/default.nix b/pkgs/development/python-modules/lupa/default.nix
index 8851028d10a3..b2123b92eb1f 100644
--- a/pkgs/development/python-modules/lupa/default.nix
+++ b/pkgs/development/python-modules/lupa/default.nix
@@ -2,20 +2,28 @@
 , buildPythonPackage
 , cython
 , fetchPypi
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "lupa";
   version = "2.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-rT/vSGvnrd3TSf6anDk3iQYTEs+Y68UztIm+NPSEy3k=";
   };
 
-  nativeBuildInputs = [ cython ];
+  nativeBuildInputs = [
+    cython
+  ];
 
-  pythonImportsCheck = [ "lupa" ];
+  pythonImportsCheck = [
+    "lupa"
+  ];
 
   meta = with lib; {
     description = "Lua in Python";
