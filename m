From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.pylint: add missing deps, adjust pytest-xdist param
Date: Fri, 15 Apr 2022 01:53:31 +0000
Message-ID: <168737.patch.1a80cfa02502@nixpkgs.nixlore.dev>
In-Reply-To: <168737@nixpkgs.nixlore.dev>
References: <168737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168737/commits/1a80cfa0250212292729e1e1b84dac0948a51677
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylint/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index 20f6492a915f..4f6824381b24 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -5,12 +5,14 @@
 , pythonOlder
 , installShellFiles
 , astroid
+, dill
 , isort
 , GitPython
 , mccabe
 , platformdirs
 , toml
 , pytest-benchmark
+, pytest-timeout
 , pytest-xdist
 , pytestCheckHook
 }:
@@ -34,6 +36,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     astroid
+    dill
     isort
     mccabe
     platformdirs
@@ -49,6 +52,7 @@ buildPythonPackage rec {
   checkInputs = [
     GitPython
     pytest-benchmark
+    pytest-timeout
     pytest-xdist
     pytestCheckHook
   ];
@@ -62,7 +66,7 @@ buildPythonPackage rec {
   '';
 
   pytestFlagsArray = [
-    "-n auto"
+    "-n $NIX_BUILD_CORES"
   ];
 
   disabledTestPaths = [
