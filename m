From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.telegraph: add changelog to meta
Date: Sun, 25 Dec 2022 20:43:55 +0000
Message-ID: <207732.patch.38a1e971f863@nixpkgs.nixlore.dev>
In-Reply-To: <207732@nixpkgs.nixlore.dev>
References: <207732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207732/commits/38a1e971f863e115b57f4fbd3d789dce7bf1ced6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update disabled
---
 .../python-modules/telegraph/default.nix      | 36 +++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
index d4e4331ff29d..9eb246a99ea3 100644
--- a/pkgs/development/python-modules/telegraph/default.nix
+++ b/pkgs/development/python-modules/telegraph/default.nix
@@ -10,25 +10,17 @@
 buildPythonPackage rec {
   pname = "telegraph";
   version = "2.2.0";
-  disabled = pythonOlder "3.6";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     repo = "telegraph";
     owner = "python273";
-    sha256 = "sha256-xARX8lSOftNVYY4InR5vU4OiguCJJJZv/W76G9eLgNY=";
     rev = "refs/tags/v${version}";
+    hash = "sha256-xARX8lSOftNVYY4InR5vU4OiguCJJJZv/W76G9eLgNY=";
   };
 
-  checkInputs = [ pytestCheckHook ];
-
-  pytestFlagsArray = [ "tests/" ];
-
-  disabledTests = [
-    "test_get_page"
-  ];
-
-  doCheck = true;
-
   propagatedBuildInputs = [
     requests
   ];
@@ -39,12 +31,28 @@ buildPythonPackage rec {
     ];
   };
 
+  checkInputs = [
+    pytestCheckHook
+  ];
 
-  pythonImportsCheck = [ "telegraph" ];
+  pytestFlagsArray = [
+    "tests/"
+  ];
+
+  disabledTests = [
+    "test_get_page"
+  ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [
+    "telegraph"
+  ];
 
   meta = with lib; {
-    homepage = "https://github.com/python273/telegraph";
     description = "Telegraph API wrapper";
+    homepage = "https://github.com/python273/telegraph";
+    changelog = "https://github.com/python273/telegraph/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ gp2112 ];
   };
