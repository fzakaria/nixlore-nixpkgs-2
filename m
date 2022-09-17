From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pep440: 0.1.1 -> 0.1.2
Date: Sat, 17 Sep 2022 18:24:46 +0000
Message-ID: <191693.patch.68fcdc4bc6f3@nixpkgs.nixlore.dev>
In-Reply-To: <191693@nixpkgs.nixlore.dev>
References: <191693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191693/commits/68fcdc4bc6f3dac1f64a45327eae1a0320b9059a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pep440/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pep440/default.nix b/pkgs/development/python-modules/pep440/default.nix
index 2bb4cdde5d20..ebaade39ce99 100644
--- a/pkgs/development/python-modules/pep440/default.nix
+++ b/pkgs/development/python-modules/pep440/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pep440";
-  version = "0.1.1";
+  version = "0.1.2";
   format = "flit";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-E9F4mHaavQKK8PYnRcnOdfW7mXcBKn1dTInCknLeNO4=";
+    hash = "sha256-WLNyRswrE/7hyio8CSyzcE0h7PYhpb27Fo5E5pf20E0=";
   };
 
   nativeBuildInputs = [
@@ -26,6 +26,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # Don't run CLI tests
+    "tests/test_cli.py"
+  ];
+
   pythonImportsCheck = [
     "pep440"
   ];
