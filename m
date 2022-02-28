From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pydocstyle: disable on older Python releases
Date: Mon, 28 Feb 2022 13:41:36 +0000
Message-ID: <162222.patch.163bc257205b@nixpkgs.nixlore.dev>
In-Reply-To: <162222@nixpkgs.nixlore.dev>
References: <162222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162222/commits/163bc257205b7d4286f69225ce8acb59d29b7aca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydocstyle/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pydocstyle/default.nix b/pkgs/development/python-modules/pydocstyle/default.nix
index 0658e1857174..6740e24c3c10 100644
--- a/pkgs/development/python-modules/pydocstyle/default.nix
+++ b/pkgs/development/python-modules/pydocstyle/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, isPy3k
+, pythonOlder
 , fetchFromGitHub
 , snowballstemmer
 , pytestCheckHook
@@ -9,15 +9,15 @@
 buildPythonPackage rec {
   pname = "pydocstyle";
   version = "6.1.1";
-  disabled = !isPy3k;
-
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = pname;
     rev = version;
-    sha256 = "sha256-j0WMD2qKDdMaKG2FxrrM/O7zX4waJ1afaRPRv70djkE=";
+    hash = "sha256-j0WMD2qKDdMaKG2FxrrM/O7zX4waJ1afaRPRv70djkE=";
   };
 
   propagatedBuildInputs = [
@@ -32,6 +32,10 @@ buildPythonPackage rec {
     "src/tests/test_integration.py" # runs pip install
   ];
 
+  pythonImportsCheck = [
+    "pydocstyle"
+  ];
+
   meta = with lib; {
     description = "Python docstring style checker";
     homepage = "https://github.com/PyCQA/pydocstyle";
