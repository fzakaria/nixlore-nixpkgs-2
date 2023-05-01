From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.dipy: add changelog to meta
Date: Mon, 01 May 2023 12:41:23 +0000
Message-ID: <229277.patch.b54d45dca0b0@nixpkgs.nixlore.dev>
In-Reply-To: <229277@nixpkgs.nixlore.dev>
References: <229277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229277/commits/b54d45dca0b09512997d29a84051f9cdb4027d60
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dipy/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dipy/default.nix b/pkgs/development/python-modules/dipy/default.nix
index f8b3b169d5b4..22290b692240 100644
--- a/pkgs/development/python-modules/dipy/default.nix
+++ b/pkgs/development/python-modules/dipy/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , pythonOlder
 , packaging
-, pytest
 , cython
 , numpy
 , scipy
@@ -15,6 +14,7 @@
 buildPythonPackage rec {
   pname = "dipy";
   version = "1.7.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
@@ -25,7 +25,11 @@ buildPythonPackage rec {
     hash = "sha256-sfqCK2r9Io1gDDHL9s9R37J0h9KcOQML3B2zJx2+QuA=";
   };
 
-  nativeBuildInputs = [ cython packaging ];
+  nativeBuildInputs = [
+    cython
+    packaging
+  ];
+
   propagatedBuildInputs = [
     numpy
     scipy
@@ -34,8 +38,6 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  nativeCheckInputs = [ pytest ];
-
   # disable tests for now due to:
   #   - some tests require data download (see dipy/dipy/issues/2092);
   #   - running the tests manually causes a multiprocessing hang;
@@ -64,6 +66,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://dipy.org/";
     description = "Diffusion imaging toolkit for Python";
+    changelog = "https://github.com/dipy/dipy/blob/${version}/Changelog";
     license = licenses.bsd3;
     maintainers = with maintainers; [ bcdarwin ];
   };
