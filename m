From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python{27,310}Packages.deprecation: constrain unittest2 to python2
Date: Mon, 21 Nov 2022 19:48:06 +0000
Message-ID: <202236.patch.e3dec2e789cd@nixpkgs.nixlore.dev>
In-Reply-To: <202236@nixpkgs.nixlore.dev>
References: <202236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202236/commits/e3dec2e789cd81964dec8cd1ef985332dea907a3
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deprecation/default.nix       | 16 +++++-----------
 .../python2-modules/deprecation/default.nix      |  7 +++++++
 pkgs/top-level/python2-packages.nix              |  4 ++++
 3 files changed, 16 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/development/python2-modules/deprecation/default.nix

diff --git a/pkgs/development/python-modules/deprecation/default.nix b/pkgs/development/python-modules/deprecation/default.nix
index 0e15f2d74c61..e32e8cc5df06 100644
--- a/pkgs/development/python-modules/deprecation/default.nix
+++ b/pkgs/development/python-modules/deprecation/default.nix
@@ -1,10 +1,8 @@
-{ lib, buildPythonPackage, fetchPypi
+{ lib
+, buildPythonPackage
+, fetchPypi
 , fetchpatch
 , packaging
-, python
-, pythonAtLeast
-, pythonOlder
-, unittest2
 , unittestCheckHook
 }:
 
@@ -17,7 +15,7 @@ buildPythonPackage rec {
     sha256 = "1zqqjlgmhgkpzg9ss5ki8wamxl83xn51fs6gn2a8cxsx9vkbvcvj";
   };
 
-  patches = lib.optionals (pythonAtLeast "3.10") [
+  patches = [
     # fixes for python 3.10 test suite
     (fetchpatch {
       url = "https://github.com/briancurtin/deprecation/pull/57/commits/e13e23068cb8d653a02a434a159e8b0b7226ffd6.patch";
@@ -28,11 +26,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ packaging ];
 
-  # avoiding mass rebuilds for python3.9, but no longer
-  # needed with patch
-  checkInputs = [ unittestCheckHook ] ++ lib.optionals (pythonOlder "3.10") [
-    unittest2
-  ];
+  checkInputs = [ unittestCheckHook ];
 
   meta = with lib; {
     description = "A library to handle automated deprecations";
diff --git a/pkgs/development/python2-modules/deprecation/default.nix b/pkgs/development/python2-modules/deprecation/default.nix
new file mode 100644
index 000000000000..8763a066ff8e
--- /dev/null
+++ b/pkgs/development/python2-modules/deprecation/default.nix
@@ -0,0 +1,7 @@
+{ deprecation, unittest2 }:
+
+deprecation.overridePythonAttrs (oldAttrs: {
+  checkInputs = oldAttrs.checkInputs ++ [
+    unittest2
+  ];
+})
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 773f8d860f0a..bab88db62665 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -27,6 +27,10 @@ with self; with super; {
 
   coverage = callPackage ../development/python2-modules/coverage { };
 
+  deprecation = callPackage ../development/python2-modules/deprecation {
+    inherit deprecation;
+  };
+
   enum = callPackage ../development/python2-modules/enum { };
 
   filelock =  callPackage ../development/python2-modules/filelock { };
