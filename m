From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pep517: 0.9.1 -> 0.12.0
Date: Sat, 08 Jan 2022 11:51:01 +0000
Message-ID: <153993.patch.747eaba90612@nixpkgs.nixlore.dev>
In-Reply-To: <153993@nixpkgs.nixlore.dev>
References: <153993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153993/commits/747eaba90612fab04249f8ea4d51822cc9f5bd88
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pep517/default.nix         | 50 +++++++++++++------
 1 file changed, 34 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pep517/default.nix b/pkgs/development/python-modules/pep517/default.nix
index 90dc50461990..35d1a67bbb7f 100644
--- a/pkgs/development/python-modules/pep517/default.nix
+++ b/pkgs/development/python-modules/pep517/default.nix
@@ -2,24 +2,26 @@
 , buildPythonPackage
 , fetchPypi
 , flit-core
-, toml
-, pythonOlder
 , importlib-metadata
-, zipp
+, pip
 , pytestCheckHook
+, pythonOlder
+, setuptools
 , testpath
-, mock
-, pip
+, tomli
+, zipp
 }:
 
 buildPythonPackage rec {
   pname = "pep517";
-  version = "0.9.1";
+  version = "0.12.0";
   format = "pyproject";
 
+  disabled = pythonOlder "3.6";
+
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0zqidxah03qpnp6zkg3zd1kmd5f79hhdsfmlc0cldaniy80qddxf";
+    hash = "sha256-kxN42T0RspjPUR3WNM9epMskmijvhBYLMkfumvtOirA=";
   };
 
   nativeBuildInputs = [
@@ -27,26 +29,42 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    toml
+    tomli
   ] ++ lib.optionals (pythonOlder "3.8") [
-    importlib-metadata zipp
+    importlib-metadata
+    zipp
   ];
 
   checkInputs = [
+    pip
     pytestCheckHook
+    setuptools
     testpath
-    mock
-    pip
   ];
 
-  preCheck = ''
-    rm pytest.ini # wants flake8
-    rm tests/test_meta.py # wants to run pip
+  postPatch = ''
+    substituteInPlace pytest.ini \
+      --replace "--flake8" ""
   '';
 
-  meta = {
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/test_meta.py"
+  ];
+
+  disabledTests = [
+    "test_issue_104"
+    "test_setup_py"
+  ];
+
+  pythonImportsCheck = [
+    "pep517"
+  ];
+
+  meta = with lib; {
     description = "Wrappers to build Python packages using PEP 517 hooks";
-    license = lib.licenses.mit;
+    license = licenses.mit;
     homepage = "https://github.com/pypa/pep517";
+    maintainers = with maintainers; [ ];
   };
 }
