From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python310Packages.pyproject-hooks: Bootstrap package
Date: Wed, 17 May 2023 15:42:50 +0000
Message-ID: <232451.patch.c973046ca9db@nixpkgs.nixlore.dev>
In-Reply-To: <232451@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451/commits/c973046ca9dbc6a396c681ea74d2303c1fca22a3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyproject-hooks/default.nix               | 27 ++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyproject-hooks/default.nix b/pkgs/development/python-modules/pyproject-hooks/default.nix
index 76bf3902c3d2..e19bca23179c 100644
--- a/pkgs/development/python-modules/pyproject-hooks/default.nix
+++ b/pkgs/development/python-modules/pyproject-hooks/default.nix
@@ -1,7 +1,13 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+
+# build
 , flit-core
+, installer
+, python
+
+# tests
 , pytestCheckHook
 , pythonOlder
 , setuptools
@@ -12,11 +18,11 @@
 buildPythonPackage rec {
   pname = "pyproject-hooks";
   version = "1.0.0";
-  format = "pyproject";
+  format = "other";
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi rec {
+  src = fetchPypi {
     pname = "pyproject_hooks";
     inherit version;
     hash = "sha256-8nGymLl/WVXVP7ErcsH7GUjCLBprcLMVxUztrKAmTvU=";
@@ -24,6 +30,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     flit-core
+    installer
   ];
 
   propagatedBuildInputs = [
@@ -31,6 +38,20 @@ buildPythonPackage rec {
     tomli
   ];
 
+  buildPhase = ''
+    runHook preBuild
+    ${python.interpreter} -m flit_core.wheel
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ${python.interpreter} -m installer --prefix "$out" dist/*.whl
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
   nativeCheckInputs = [
     pytestCheckHook
     setuptools
@@ -52,6 +73,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pypa/pyproject-hooks";
     changelog = "https://github.com/pypa/pyproject-hooks/blob/v${version}/docs/changelog.rst";
     license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
+    maintainers = teams.python.members;
   };
 }
