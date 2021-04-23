From: "Aiken Cairncross" <acairncross@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.onnx: Patch out pytest-runner
Date: Fri, 23 Apr 2021 19:01:36 +0000
Message-ID: <120444.patch.ce4ebc5bc88c@nixpkgs.nixlore.dev>
In-Reply-To: <120444@nixpkgs.nixlore.dev>
References: <120444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120444/commits/ce4ebc5bc88cd6d98bd95b2d7473a5a207a0fd0e
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnx/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
index 62e12ebe7163..cf1d595d90cd 100644
--- a/pkgs/development/python-modules/onnx/default.nix
+++ b/pkgs/development/python-modules/onnx/default.nix
@@ -9,7 +9,6 @@
 , six
 , typing-extensions
 , pytestCheckHook
-, pytestrunner
 , nbval
 , tabulate
 }:
@@ -37,7 +36,6 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytestCheckHook
-    pytestrunner
     nbval
     tabulate
   ];
@@ -45,6 +43,9 @@ buildPythonPackage rec {
   postPatch = ''
     chmod +x tools/protoc-gen-mypy.sh.in
     patchShebangs tools/protoc-gen-mypy.sh.in tools/protoc-gen-mypy.py
+
+    substituteInPlace setup.py \
+      --replace "setup_requires.append('pytest-runner')" ""
   '';
 
   preBuild = ''
