From: "Joel" <joel@joel.tokyo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.packaging: 20.9 -> 21.3
Date: Sat, 13 Nov 2021 10:54:42 +0000
Message-ID: <145735.patch.29276e2dfd4e@nixpkgs.nixlore.dev>
In-Reply-To: <145735@nixpkgs.nixlore.dev>
References: <145735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145735/commits/29276e2dfd4e83ab3515de310cbdb3604d456802
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- six is no longer a requirement
- add pythonImportsCheck
- remove checkInputs as tests are not executed
---
 pkgs/development/python-modules/packaging/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/packaging/default.nix b/pkgs/development/python-modules/packaging/default.nix
index d76b5b1723ef..42ce0fc3ac98 100644
--- a/pkgs/development/python-modules/packaging/default.nix
+++ b/pkgs/development/python-modules/packaging/default.nix
@@ -10,24 +10,21 @@
 
 buildPythonPackage rec {
   pname = "packaging";
-  version = "20.9";
+  version = "21.3";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-WzJ6wTINyGPcpy9FFOzAhvMRhnRLhKIwN0zB/Xdv6uU=";
+    sha256 = "dd47c42927d89ab911e606518907cc2d3a1f38bbd026385970643f9c5b8ecfeb";
   };
 
   nativeBuildInputs = [
     setuptools
   ];
 
-  propagatedBuildInputs = [ pyparsing six ];
+  propagatedBuildInputs = [ pyparsing ];
 
-  checkInputs = [
-    pytestCheckHook
-    pretend
-  ];
+  pythonImportsCheck = [ "pyparsing" ];
 
   # Prevent circular dependency
   doCheck = false;
