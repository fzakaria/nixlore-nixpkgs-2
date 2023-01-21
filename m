From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python310Packages.nox: fix build
Date: Sat, 21 Jan 2023 10:32:55 +0000
Message-ID: <211901.patch.7997466ccda8@nixpkgs.nixlore.dev>
In-Reply-To: <211901@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901/commits/7997466ccda8f27f1419abd9ca95141104b00234
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- adjust inputs
- disable on unsupported Python releases
---
 .../python-modules/nox/default.nix            | 50 +++++++++++++++----
 1 file changed, 39 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
index f12f2f1b5c57..bc84559345a4 100644
--- a/pkgs/development/python-modules/nox/default.nix
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -1,15 +1,18 @@
 { lib
-, buildPythonPackage
-, fetchFromGitHub
-, flit-core
 , argcomplete
+, buildPythonPackage
 , colorlog
+, fetchFromGitHub
+, fetchpatch
+, setuptools
+, importlib-metadata
+, jinja2
 , packaging
-, virtualenv
 , pytestCheckHook
-, pytest-cov
-, jinja2
+, pythonOlder
 , tox
+, typing-extensions
+, virtualenv
 }:
 
 buildPythonPackage rec {
@@ -17,16 +20,26 @@ buildPythonPackage rec {
   version = "2022.11.21";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "wntrblm";
     repo = pname;
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-N70yBZyrtdQvgaJzkskG3goHit8eH0di9jHycuAwzfU=";
   };
 
+  patches = [
+    # Remove rogue mocking of py._path, https://github.com/wntrblm/nox/pull/677
+    (fetchpatch {
+      name = "remove-py-pyth.patch";
+      url = "https://github.com/wntrblm/nox/commit/44d06b679761e21d76bb96b2b8ffe0ffbe3d4fd0.patch";
+      hash = "sha256-KRDVwbBMBd4GdiAcGJyS7DTNUw3Pumt0JO1igx6npnc=";
+    })
+  ];
+
   nativeBuildInputs = [
-    pytestCheckHook
-    pytest-cov
+    setuptools
   ];
 
   propagatedBuildInputs = [
@@ -34,17 +47,32 @@ buildPythonPackage rec {
     colorlog
     packaging
     virtualenv
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    typing-extensions
+    importlib-metadata
   ];
 
+
   checkInputs = [
     jinja2
     tox
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "nox"
+  ];
+
+  disabledTestPaths = [
+    # AttributeError: module 'tox.config' has...
+    "tests/test_tox_to_nox.py"
   ];
 
   meta = with lib; {
-    homepage = "https://nox.thea.codes/";
     description = "Flexible test automation for Python";
+    homepage = "https://nox.thea.codes/";
+    changelog = "https://github.com/wntrblm/nox/blob/${version}/CHANGELOG.md";
     license = licenses.asl20;
-    maintainers = with maintainers; [ doronbehar ];
+    maintainers = with maintainers; [ doronbehar fab ];
   };
 }
