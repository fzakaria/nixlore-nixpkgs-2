From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.typeguard: 2.13.30 -> 4.0.0
Date: Sun, 02 Jul 2023 14:41:43 +0000
Message-ID: <241118.patch.3fbfefa6c753@nixpkgs.nixlore.dev>
In-Reply-To: <241118@nixpkgs.nixlore.dev>
References: <241118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241118/commits/3fbfefa6c7535cc2f911c1410e87fc896e47277a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/agronholm/typeguard/blob/4.0.0/docs/versionhistory.rst
---
 .../python-modules/typeguard/default.nix      | 59 +++++++++++--------
 1 file changed, 36 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/typeguard/default.nix b/pkgs/development/python-modules/typeguard/default.nix
index c2a6171e1b81..f02a68857e0b 100644
--- a/pkgs/development/python-modules/typeguard/default.nix
+++ b/pkgs/development/python-modules/typeguard/default.nix
@@ -1,27 +1,42 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchPypi
+, glibcLocales
+, importlib-metadata
+, mypy
+, pytestCheckHook
 , pythonOlder
-, lib
 , setuptools-scm
-, pytestCheckHook
-, typing-extensions
-, sphinxHook
 , sphinx-autodoc-typehints
 , sphinx-rtd-theme
-, glibcLocales
+, sphinxHook
+, typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "typeguard";
-  version = "2.13.3";
-  disabled = pythonOlder "3.5";
-  outputs = [ "out" "doc" ];
+  version = "4.0.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  outputs = [
+    "out"
+    "doc"
+  ];
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "00edaa8da3a133674796cf5ea87d9f4b4c367d77476e185e80251cc13dfbb8c4";
+    hash = "sha256-GU+z28sG6pyvcIjzvv7gFN5XlhaJ+chZrFI5se9h2Yc=";
   };
 
+  LC_ALL = "en_US.utf-8";
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace " --cov" ""
+  '';
+
   nativeBuildInputs = [
     glibcLocales
     setuptools-scm
@@ -30,27 +45,25 @@ buildPythonPackage rec {
     sphinx-rtd-theme
   ];
 
-  LC_ALL = "en_US.utf-8";
-
-  postPatch = ''
-    substituteInPlace setup.cfg --replace " --cov" ""
-  '';
-
-  nativeCheckInputs = [ pytestCheckHook typing-extensions ];
+  propagatedBuildInputs = lib.optionals (pythonOlder "3.10") [
+    importlib-metadata
+  ] ++ lib.optionals (pythonOlder "3.11") [
+    typing-extensions
+  ];
 
-  disabledTestPaths = [
-    # mypy tests aren't passing with latest mypy
-    "tests/mypy"
+  nativeCheckInputs = [
+    mypy
+    pytestCheckHook
   ];
 
-  disabledTests = [
-    # not compatible with python3.10
-    "test_typed_dict"
+  pythonImportsCheck = [
+    "typeguard"
   ];
 
   meta = with lib; {
     description = "This library provides run-time type checking for functions defined with argument type annotations";
     homepage = "https://github.com/agronholm/typeguard";
+    changelog = "https://github.com/agronholm/typeguard/blob/${version}/docs/versionhistory.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
