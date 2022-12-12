From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.nptyping: add changelog to meta
Date: Mon, 12 Dec 2022 07:43:14 +0000
Message-ID: <205731.patch.f253a116935b@nixpkgs.nixlore.dev>
In-Reply-To: <205731@nixpkgs.nixlore.dev>
References: <205731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205731/commits/f253a116935b97d65a7fd1fcb70e712a8109eadb
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nptyping/default.nix       | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nptyping/default.nix b/pkgs/development/python-modules/nptyping/default.nix
index 46e2a80102c9..78e417c43e06 100644
--- a/pkgs/development/python-modules/nptyping/default.nix
+++ b/pkgs/development/python-modules/nptyping/default.nix
@@ -15,6 +15,7 @@
 buildPythonPackage rec {
   pname = "nptyping";
   version = "2.4.1";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
@@ -25,14 +26,25 @@ buildPythonPackage rec {
     hash = "sha256-jV2MVMP/tlYN3djoViemGaJyzREoOJJamwG97WFhIvc=";
   };
 
-  propagatedBuildInputs = [ numpy ];
+  propagatedBuildInputs = [
+    numpy
+  ];
 
   checkInputs = [
-    beartype feedparser invoke mypy pandas pytestCheckHook typeguard
+    beartype
+    feedparser
+    invoke
+    mypy
+    pandas
+    pytestCheckHook
+    typeguard
+  ];
+
+  disabledTests = [
+    # tries to download data
+    "test_pandas_stubs_fork_is_synchronized"
   ];
 
-  # tries to download data
-  disabledTests = [ "test_pandas_stubs_fork_is_synchronized" ];
   disabledTestPaths = [
     # missing pyright import:
     "tests/test_pyright.py"
@@ -50,6 +62,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Type hints for numpy";
     homepage = "https://github.com/ramonhagenaars/nptyping";
+    changelog = "https://github.com/ramonhagenaars/nptyping/blob/v${version}/HISTORY.md";
     license = licenses.mit;
     maintainers = with maintainers; [ bcdarwin ];
   };
