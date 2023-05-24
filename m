From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.typeguard: 2.13.3 -> 3.0.2
Date: Wed, 24 May 2023 19:44:57 +0000
Message-ID: <233870.patch.bd86242db177@nixpkgs.nixlore.dev>
In-Reply-To: <233870@nixpkgs.nixlore.dev>
References: <233870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233870/commits/bd86242db1779c316f8c900a6f4fa25123f49787
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typeguard/default.nix      | 58 +++++++++----------
 1 file changed, 28 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/typeguard/default.nix b/pkgs/development/python-modules/typeguard/default.nix
index c2a6171e1b81..b4ca0fb0ffb7 100644
--- a/pkgs/development/python-modules/typeguard/default.nix
+++ b/pkgs/development/python-modules/typeguard/default.nix
@@ -1,57 +1,55 @@
-{ buildPythonPackage
-, fetchPypi
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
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
+, importlib-metadata
+, typing-extensions
+, mypy
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "typeguard";
-  version = "2.13.3";
-  disabled = pythonOlder "3.5";
+  version = "3.0.2";
+  format = "pyproject";
+  disabled = pythonOlder "3.7";
   outputs = [ "out" "doc" ];
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "00edaa8da3a133674796cf5ea87d9f4b4c367d77476e185e80251cc13dfbb8c4";
+  src = fetchFromGitHub {
+    owner = "agronholm";
+    repo = "typeguard";
+    rev = "refs/tags/${version}";
+    hash = "sha256-1Cl34HDbAEiTFMMVgYlCv9e6RtwHu7h7PgpCttuCu3c=";
   };
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   nativeBuildInputs = [
-    glibcLocales
     setuptools-scm
-    sphinxHook
     sphinx-autodoc-typehints
     sphinx-rtd-theme
+    sphinxHook
   ];
 
-  LC_ALL = "en_US.utf-8";
-
-  postPatch = ''
-    substituteInPlace setup.cfg --replace " --cov" ""
-  '';
-
-  nativeCheckInputs = [ pytestCheckHook typing-extensions ];
-
-  disabledTestPaths = [
-    # mypy tests aren't passing with latest mypy
-    "tests/mypy"
+  propagatedBuildInputs = [
+    importlib-metadata
+    typing-extensions
   ];
 
-  disabledTests = [
-    # not compatible with python3.10
-    "test_typed_dict"
+  nativeCheckInputs = [
+    mypy
+    pytestCheckHook
   ];
 
   meta = with lib; {
-    description = "This library provides run-time type checking for functions defined with argument type annotations";
+    description = "Run-time type checker for Python";
     homepage = "https://github.com/agronholm/typeguard";
+    changelog = "https://github.com/agronholm/typeguard/releases/tag/${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ kira-bruneau ];
   };
 }
