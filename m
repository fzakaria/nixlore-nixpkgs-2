From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typeguard: 2.12.1 -> 2.13.0
Date: Fri, 19 Nov 2021 23:23:07 +0000
Message-ID: <146705.patch.1a6a9cab03e7@nixpkgs.nixlore.dev>
In-Reply-To: <146705@nixpkgs.nixlore.dev>
References: <146705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146705/commits/1a6a9cab03e7ca35cbe2b692f1f8ef62713067f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typeguard/default.nix      | 45 ++++++++++---------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/typeguard/default.nix b/pkgs/development/python-modules/typeguard/default.nix
index 0385bd707068..717a45aef863 100644
--- a/pkgs/development/python-modules/typeguard/default.nix
+++ b/pkgs/development/python-modules/typeguard/default.nix
@@ -1,43 +1,46 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchPypi
+, pytestCheckHook
 , pythonOlder
-, lib
 , setuptools-scm
-, pytest
 , typing-extensions
-, glibcLocales
 }:
 
 buildPythonPackage rec {
   pname = "typeguard";
-  version = "2.12.1";
+  version = "2.13.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "c2af8b9bdd7657f4bd27b45336e7930171aead796711bc4cfc99b4731bb9d051";
+    sha256 = "sha256-BOOPkutZQQyTddO+I99l4KdkPy6Ly9QhQj2AjS+emd8=";
   };
 
-  buildInputs = [ setuptools-scm ];
-  nativeBuildInputs = [ glibcLocales ];
-
-  LC_ALL="en_US.utf-8";
-
-  postPatch = ''
-    substituteInPlace setup.cfg --replace " --cov" ""
-  '';
+  buildInputs = [
+    setuptools-scm
+  ];
 
-  checkInputs = [ pytest typing-extensions ];
+  checkInputs = [
+    pytestCheckHook
+    typing-extensions
+  ];
 
-  # mypy tests aren't passing with latest mypy
-  checkPhase = ''
-    py.test . --ignore=tests/mypy
-  '';
+  disabledTestPaths = [
+    # mypy tests aren't passing with latest mypy
+    "tests/mypy"
+  ];
 
-  disabled = pythonOlder "3.3";
+  pythonImportsCheck = [
+    "typeguard"
+  ];
 
   meta = with lib; {
-    description = "This library provides run-time type checking for functions defined with argument type annotations";
+    description = "Python library which provides run-time type checking for functions defined with argument type annotations";
     homepage = "https://github.com/agronholm/typeguard";
     license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
 }
