From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-automodapi: enable tests
Date: Fri, 07 Oct 2022 19:33:05 +0000
Message-ID: <194973.patch.6fb37700bd06@nixpkgs.nixlore.dev>
In-Reply-To: <194973@nixpkgs.nixlore.dev>
References: <194973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194973/commits/6fb37700bd0694ccfb9cbed150bd6695d3dc1013
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-automodapi/default.nix             | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-automodapi/default.nix b/pkgs/development/python-modules/sphinx-automodapi/default.nix
index 9786876fb66b..c8b586d0fc6e 100644
--- a/pkgs/development/python-modules/sphinx-automodapi/default.nix
+++ b/pkgs/development/python-modules/sphinx-automodapi/default.nix
@@ -1,11 +1,13 @@
 { lib
 , buildPythonPackage
+, cython
 , fetchFromGitHub
+, fetchurl
+, gcc
+, graphviz
 , pytestCheckHook
 , pythonOlder
 , sphinx
-, gcc
-, cython
 }:
 
 buildPythonPackage rec {
@@ -25,12 +27,22 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ sphinx ];
 
   # https://github.com/astropy/sphinx-automodapi/issues/155
-  doCheck = false;
+  testInventory = fetchurl {
+    # Originally: https://docs.python.org/3/objects.inv
+    url = "https://web.archive.org/web/20221007193144/https://docs.python.org/3/objects.inv";
+    hash = "sha256-1cbUmdJJSoifkiIYa70SxnLsaK3F2gvnTEWo9vo/6rY=";
+  };
+
+  postPatch = ''
+    substituteInPlace "sphinx_automodapi/tests/helpers.py" \
+      --replace '[0]), None)' "[0]), (None, '${testInventory}'))"
+  '';
 
   checkInputs = [
     pytestCheckHook
-    gcc
     cython
+    gcc
+    graphviz
   ];
 
   pythonImportsCheck = [ "sphinx_automodapi" ];
