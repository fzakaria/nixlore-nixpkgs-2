From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.nuitka: 1.1.5 -> 1.7
Date: Sun, 09 Jul 2023 07:41:52 +0000
Message-ID: <242426.patch.77ee34650e8f@nixpkgs.nixlore.dev>
In-Reply-To: <242426@nixpkgs.nixlore.dev>
References: <242426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242426/commits/77ee34650e8f3fe00c821a7ae4dc54d115c4aa64
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Nuitka/Nuitka/compare/1.1.5...1.7
---
 .../python-modules/nuitka/default.nix         | 52 ++++++++++++-------
 1 file changed, 32 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index 9eb5faa6064e..58e957d54939 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -1,45 +1,57 @@
-{ lib, stdenv
+{ lib
 , buildPythonPackage
+, ccache
 , fetchFromGitHub
-, vmprof
-, pyqt4
 , isPyPy
-, pkgs
-, scons
-, chrpath
+, ordered-set
+, python
+, setuptools
+, zstandard
 }:
 
 buildPythonPackage rec {
   pname = "nuitka";
-  version = "1.1.5";
-  format = "setuptools";
+  version = "1.7";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "Nuitka";
     repo = "Nuitka";
     rev = version;
-    hash = "sha256-8eWOcxATVS866nlN39b2VU1CuXAfcn0yQsDweHS2yDU=";
+    hash = "sha256-2meOFL2agQn9eBPy3pN6VoNmzUkYZen4XLYO5cnD2kQ=";
   };
 
-  nativeCheckInputs = [ vmprof pyqt4 ];
-  nativeBuildInputs = [ scons ];
-  propagatedBuildInputs = [ chrpath ];
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    ordered-set
+    zstandard
+  ];
+
+  nativeCheckInputs = [
+    ccache
+  ];
 
   postPatch = ''
     patchShebangs tests/run-tests
-  '' + lib.optionalString stdenv.isLinux ''
-    substituteInPlace nuitka/plugins/standard/ImplicitImports.py --replace 'locateDLL("uuid")' '"${lib.getLib pkgs.util-linux}/lib/libuuid.so"'
   '';
 
-  # We do not want any wrappers here.
-  postFixup = "";
-
   checkPhase = ''
-    tests/run-tests
+    runHook preCheck
+
+    # ./tests/run-tests takes too long to run
+    # basic test gives sufficient coverage to assume that a change is correct
+    # https://nuitka.net/doc/developer-manual.html#basic-tests
+    ${python.interpreter} tests/basics/run_all.py search
+
+    runHook postCheck
   '';
 
-  # Problem with a subprocess (parts)
-  doCheck = false;
+  pythonImportsCheck = [
+    "nuitka"
+  ];
 
   # Requires CPython
   disabled = isPyPy;
