From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.meson-python: 0.12.1 -> 0.13.2
Date: Fri, 30 Jun 2023 20:14:34 +0000
Message-ID: <240791.patch.54966a82a2a1@nixpkgs.nixlore.dev>
In-Reply-To: <240791@nixpkgs.nixlore.dev>
References: <240791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240791/commits/54966a82a2a1abe9dcf45711b7d7949983d3defb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mesonbuild/meson-python/blob/0.13.2/CHANGELOG.rst
---
 .../python-modules/meson-python/default.nix   | 43 +++++++++++++------
 1 file changed, 30 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/meson-python/default.nix b/pkgs/development/python-modules/meson-python/default.nix
index 20008b2b5341..ebde8ba8cb31 100644
--- a/pkgs/development/python-modules/meson-python/default.nix
+++ b/pkgs/development/python-modules/meson-python/default.nix
@@ -1,25 +1,32 @@
 { lib
 , stdenv
 , buildPythonPackage
-, fetchPypi
 , colorama
+, cython
+, fetchPypi
+, git
 , meson
 , ninja
 , pyproject-metadata
+, pytest-mock
+, pytestCheckHook
+, pythonOlder
 , tomli
 , typing-extensions
-, pythonOlder
+, wheel
 }:
 
 buildPythonPackage rec {
   pname = "meson-python";
-  version = "0.12.1";
+  version = "0.13.2";
   format = "pyproject";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit version;
     pname = "meson_python";
-    hash = "sha256-PVs+WB1wpYqXucEWp16Xp2zEtMfnX6Blj8g5I3Hi8sI=";
+    hash = "sha256-gLyd6Jis0260uUWvqveitMoAGJxRhw1TXjKXYZEM+Oo=";
   };
 
   nativeBuildInputs = [
@@ -40,18 +47,28 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  # Ugly work-around. Drop ninja dependency.
-  # We already have ninja, but it comes without METADATA.
-  # Building ninja-python-distributions is the way to go.
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace "'ninja'," ""
-  '';
+  nativeCheckInputs = [
+    cython
+    git
+    pytest-mock
+    pytestCheckHook
+    wheel
+  ];
+
+  pythonImportsCheck = [
+    "mesonpy"
+  ];
+
+  disabledTestPaths = [
+    # Issue with subprocess
+    "tests/test_pep518.py"
+  ];
 
-  meta = {
+  meta = with lib; {
     changelog = "https://github.com/mesonbuild/meson-python/blob/${version}/CHANGELOG.rst";
     description = "Meson Python build backend (PEP 517)";
     homepage = "https://github.com/mesonbuild/meson-python";
-    license = [ lib.licenses.mit ];
-    maintainers = [ lib.maintainers.fridh ];
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fridh ];
   };
 }
