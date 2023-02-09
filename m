From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.aiowinreg: 0.0.7 -> 0.0.8
Date: Thu, 09 Feb 2023 12:25:32 +0000
Message-ID: <215505.patch.974d4d30fe56@nixpkgs.nixlore.dev>
In-Reply-To: <215505@nixpkgs.nixlore.dev>
References: <215505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215505/commits/974d4d30fe56ec842fe579466ddb9667c24a10c0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skelsec/aiowinreg/compare/refs/tags/0.0.7...0.0.8

Changelog: https://github.com/skelsec/aiowinreg/releases/tag/0.0.8
---
 .../python-modules/aiowinreg/default.nix      | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiowinreg/default.nix b/pkgs/development/python-modules/aiowinreg/default.nix
index 59a2483d02ee..37631969ce1a 100644
--- a/pkgs/development/python-modules/aiowinreg/default.nix
+++ b/pkgs/development/python-modules/aiowinreg/default.nix
@@ -1,20 +1,23 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
+, prompt-toolkit
 , pythonOlder
 , winacl
-, prompt-toolkit
 }:
 
 buildPythonPackage rec {
   pname = "aiowinreg";
-  version = "0.0.7";
+  version = "0.0.8";
+  format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1p88q2b6slm1sw3234r40s9jd03fqlkcx8y3iwg6ihf0z4ww14d1";
+  src = fetchFromGitHub {
+    owner = "skelsec";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-4/xElE70rJKBMS1HdHb6BlcKs4gzNfuEo/6ahN6ixSM=";
   };
 
   propagatedBuildInputs = [
@@ -25,11 +28,14 @@ buildPythonPackage rec {
   # Project doesn't have tests
   doCheck = false;
 
-  pythonImportsCheck = [ "aiowinreg" ];
+  pythonImportsCheck = [
+    "aiowinreg"
+  ];
 
   meta = with lib; {
     description = "Python module to parse the registry hive";
     homepage = "https://github.com/skelsec/aiowinreg";
+    changelog = "https://github.com/skelsec/aiowinreg/releases/tag/${version}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
   };
