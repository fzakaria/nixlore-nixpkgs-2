From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysma: enable tests
Date: Wed, 22 Dec 2021 22:30:18 +0000
Message-ID: <151845.patch.30bc15ebec2b@nixpkgs.nixlore.dev>
In-Reply-To: <151845@nixpkgs.nixlore.dev>
References: <151845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151845/commits/30bc15ebec2b061530a1b0e317299389bb4b60c7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysma/default.nix          | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pysma/default.nix b/pkgs/development/python-modules/pysma/default.nix
index 3bef8d0bb002..6ba76f32cf2c 100644
--- a/pkgs/development/python-modules/pysma/default.nix
+++ b/pkgs/development/python-modules/pysma/default.nix
@@ -1,9 +1,12 @@
 { lib
 , aiohttp
+, aioresponses
 , attrs
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , jmespath
+, pytest-aiohttp
+, pytestCheckHook
 , pythonOlder
 }:
 
@@ -14,19 +17,23 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-mQq/bbo/UrmJcPyVqvSE5SH6qf8oycGfWm3KP931hAw=";
+  src = fetchFromGitHub {
+    owner = "kellerza";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-HSezbwJg6uPy7JFflRUlaHQw5KWLEmRMgOzbP2NKGik=";
   };
-
   propagatedBuildInputs = [
     aiohttp
     attrs
     jmespath
   ];
 
-  # pypi does not contain tests and GitHub archive not available
-  doCheck = false;
+  checkInputs = [
+    aioresponses
+    pytest-aiohttp
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [
     "pysma"
