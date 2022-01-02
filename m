From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycognito: 2021.03.1 -> 2021.12.0
Date: Sun, 02 Jan 2022 00:31:12 +0000
Message-ID: <153137.patch.7fbd1bbb1129@nixpkgs.nixlore.dev>
In-Reply-To: <153137@nixpkgs.nixlore.dev>
References: <153137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153137/commits/7fbd1bbb1129302fc6f71ae7548732a4ca4a0eba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycognito/default.nix       | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pycognito/default.nix b/pkgs/development/python-modules/pycognito/default.nix
index 797da43352df..f18de1c78cda 100644
--- a/pkgs/development/python-modules/pycognito/default.nix
+++ b/pkgs/development/python-modules/pycognito/default.nix
@@ -3,23 +3,25 @@
 , buildPythonPackage
 , envs
 , fetchFromGitHub
-, isPy27
 , mock
 , pytestCheckHook
 , python-jose
+, pythonOlder
 , requests
 }:
 
 buildPythonPackage rec {
   pname = "pycognito";
-  version = "2021.03.1";
-  disabled = isPy27;
+  version = "2021.12.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "pvizeli";
     repo = pname;
     rev = version;
-    sha256 = "sha256-V3R6i1/FZrjcfRqJhczjURr/+x++iCvZ3aCK9wdEL1A=";
+    sha256 = "sha256-LHLFbr25DivdkdD2patGSljAf7VbeTh+DfmQqkbbKa0=";
   };
 
   propagatedBuildInputs = [
@@ -39,9 +41,13 @@ buildPythonPackage rec {
       --replace 'python-jose[cryptography]' 'python-jose'
   '';
 
-  pytestFlagsArray = [ "tests.py" ];
+  pytestFlagsArray = [
+    "tests.py"
+  ];
 
-  pythonImportsCheck = [ "pycognito" ];
+  pythonImportsCheck = [
+    "pycognito"
+  ];
 
   meta = with lib; {
     description = "Python class to integrate Boto3's Cognito client so it is easy to login users. With SRP support";
