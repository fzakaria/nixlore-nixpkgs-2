From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.flake8-docstrings: disable on unsupported Python releases
Date: Sat, 25 Feb 2023 12:58:17 +0000
Message-ID: <218241.patch.8a8a06bba368@nixpkgs.nixlore.dev>
In-Reply-To: <218241@nixpkgs.nixlore.dev>
References: <218241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218241/commits/8a8a06bba368e210af74312fb8a8fdda2f524c23
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flake8-docstrings/default.nix  | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-docstrings/default.nix b/pkgs/development/python-modules/flake8-docstrings/default.nix
index e8bfa036408a..50a365b25078 100644
--- a/pkgs/development/python-modules/flake8-docstrings/default.nix
+++ b/pkgs/development/python-modules/flake8-docstrings/default.nix
@@ -3,20 +3,29 @@
 , fetchPypi
 , flake8
 , pydocstyle
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "flake8-docstrings";
   version = "1.6.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9fe7c6a306064af8e62a055c2f61e9eb1da55f84bb39caef2b84ce53708ac34b";
+    hash = "sha256-n+fGowYGSvjmKgVcL2Hp6x2lX4S7OcrvK4TOU3CKw0s=";
   };
 
-  propagatedBuildInputs = [ flake8 pydocstyle ];
+  propagatedBuildInputs = [
+    flake8
+    pydocstyle
+  ];
 
-  pythonImportsCheck = [ "flake8_docstrings" ];
+  pythonImportsCheck = [
+    "flake8_docstrings"
+  ];
 
   meta = with lib; {
     description = "Extension for flake8 which uses pydocstyle to check docstrings";
