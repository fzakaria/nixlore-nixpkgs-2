From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.dunamai: 1.16.0 -> 1.18.0
Date: Tue, 29 Aug 2023 17:32:58 +0000
Message-ID: <252178.patch.3d4570836c52@nixpkgs.nixlore.dev>
In-Reply-To: <252178@nixpkgs.nixlore.dev>
References: <252178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252178/commits/3d4570836c526bbac20ff3c5c9ff3a2102fb92c0
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dunamai/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dunamai/default.nix b/pkgs/development/python-modules/dunamai/default.nix
index 87ff45fb468e4..46e2361d9db99 100644
--- a/pkgs/development/python-modules/dunamai/default.nix
+++ b/pkgs/development/python-modules/dunamai/default.nix
@@ -6,13 +6,12 @@
 , importlib-metadata
 , packaging
 , pytestCheckHook
-, setuptools
 , git
 }:
 
 buildPythonPackage rec {
   pname = "dunamai";
-  version = "1.16.0";
+  version = "1.18.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +20,7 @@ buildPythonPackage rec {
     owner = "mtkennerly";
     repo = "dunamai";
     rev = "refs/tags/v${version}";
-    hash = "sha256-pPUn+1rv76N/7WVDyWJLPVMweJ1Qbx6/P4zIKU06hSs=";
+    hash = "sha256-QKXEFwOAa5nIQZA6DHNqnWyshnN+/6qovdqjCd9WF4k=";
   };
 
   nativeBuildInputs = [
@@ -46,7 +45,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     git
     pytestCheckHook
-    setuptools
+  ];
+
+  disabledTests = [
+    # clones from github.com
+    "test__version__from_git__shallow"
   ];
 
   pythonImportsCheck = [
