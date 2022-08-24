From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python310Packages.omegaconf: 2.2.2 -> 2.2.3
Date: Wed, 24 Aug 2022 20:30:53 +0000
Message-ID: <188219.patch.1678d87ac4b8@nixpkgs.nixlore.dev>
In-Reply-To: <188219@nixpkgs.nixlore.dev>
References: <188219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188219/commits/1678d87ac4b84e61d38c27546b736a1284a3b01b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/omegaconf/default.nix      | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
index 7f34ff29fdbf..1071a642ef10 100644
--- a/pkgs/development/python-modules/omegaconf/default.nix
+++ b/pkgs/development/python-modules/omegaconf/default.nix
@@ -1,17 +1,19 @@
 { lib
+, antlr4_9-python3-runtime
 , buildPythonPackage
 , fetchFromGitHub
+, jre_minimal
+, pydevd
 , pytest-mock
 , pytestCheckHook
-, pyyaml
 , pythonOlder
-, jre_minimal
-, antlr4_9-python3-runtime
-, pydevd }:
+, pyyaml
+}:
 
 buildPythonPackage rec {
   pname = "omegaconf";
-  version = "2.2.2";
+  version = "2.2.3";
+  format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
@@ -19,13 +21,9 @@ buildPythonPackage rec {
     owner = "omry";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-bUJ80sa2ot2JSkt29eFwSiKL6R1X1+VVeE9dFIy4Mg0=";
+    hash = "sha256-sJUYi0M/6SBSeKVSJoNY7IbVmzRZVTlek8AyL2cOPAM=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py --replace 'setup_requires=["pytest-runner"]' 'setup_requires=[]'
-  '';
-
   nativeBuildInputs = [
     jre_minimal
   ];
@@ -37,16 +35,18 @@ buildPythonPackage rec {
 
   checkInputs = [
     pydevd
-    pytestCheckHook
     pytest-mock
+    pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "omegaconf" ];
+  pythonImportsCheck = [
+    "omegaconf"
+  ];
 
   meta = with lib; {
-    description = "A framework for configuring complex applications";
+    description = "Framework for configuring complex applications";
     homepage = "https://github.com/omry/omegaconf";
-    license = licenses.free;  # prior bsd license (1988)
+    license = licenses.bsd3;
     maintainers = with maintainers; [ bcdarwin ];
   };
 }
