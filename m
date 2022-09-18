From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mechanicalsoup: 1.1.0 -> 1.2.0
Date: Sun, 18 Sep 2022 11:22:20 +0000
Message-ID: <191786.patch.a315f4a27624@nixpkgs.nixlore.dev>
In-Reply-To: <191786@nixpkgs.nixlore.dev>
References: <191786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191786/commits/a315f4a2762445e17f2b7aceed9adbb9534a666f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mechanicalsoup/default.nix       | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mechanicalsoup/default.nix b/pkgs/development/python-modules/mechanicalsoup/default.nix
index 5f11d5cc9e85..3dcfee155750 100644
--- a/pkgs/development/python-modules/mechanicalsoup/default.nix
+++ b/pkgs/development/python-modules/mechanicalsoup/default.nix
@@ -1,27 +1,28 @@
 { lib
 , beautifulsoup4
 , buildPythonPackage
-, pythonAtLeast
 , fetchFromGitHub
 , lxml
 , pytest-httpbin
 , pytest-mock
 , pytestCheckHook
+, pythonOlder
 , requests
 , requests-mock
 }:
 
 buildPythonPackage rec {
   pname = "mechanicalsoup";
-  version = "1.1.0";
+  version = "1.2.0";
+  format = "setuptools";
 
-  disabled = ! pythonAtLeast "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "MechanicalSoup";
     repo = "MechanicalSoup";
     rev = "v${version}";
-    sha256 = "1mly0ivai3rx64frk7a7ra6abhdxm9x3l6s6x7sgrl9qx1z8zsp3";
+    hash = "sha256-Q5oDAgAZYYUYqjDByXNXFNVKmRyjzIGVE4LN9j8vk4c=";
   };
 
   propagatedBuildInputs = [
@@ -45,7 +46,9 @@ buildPythonPackage rec {
       --replace " --cov --cov-config .coveragerc --flake8" ""
   '';
 
-  pythonImportsCheck = [ "mechanicalsoup" ];
+  pythonImportsCheck = [
+    "mechanicalsoup"
+  ];
 
   meta = with lib; {
     description = "Python library for automating interaction with websites";
