From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.gpustat: remove pytest-runner
Date: Sat, 10 Jun 2023 14:57:02 +0000
Message-ID: <237049.patch.acf08ea113b7@nixpkgs.nixlore.dev>
In-Reply-To: <237049@nixpkgs.nixlore.dev>
References: <237049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237049/commits/acf08ea113b7fbd9a6f4895223cfe19c6a6025be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- add format
- disable on unsupported Python releases
---
 .../python-modules/gpustat/default.nix        | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gpustat/default.nix b/pkgs/development/python-modules/gpustat/default.nix
index 1acb6cf0061a..919f07a6805d 100644
--- a/pkgs/development/python-modules/gpustat/default.nix
+++ b/pkgs/development/python-modules/gpustat/default.nix
@@ -1,26 +1,34 @@
-{ buildPythonPackage
+{ lib
 , blessed
+, buildPythonPackage
 , fetchPypi
-, lib
 , mockito
 , nvidia-ml-py
 , psutil
-, pytest-runner
-, pythonRelaxDepsHook
 , pytestCheckHook
+, pythonOlder
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
   pname = "gpustat";
   version = "1.0.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-WB6P+FjDLJWjIruPA/HZ3D0Xe07LM93L7Sw3PGf04/E=";
   };
 
-  nativeBuildInputs = [ pythonRelaxDepsHook ];
-  pythonRelaxDeps = [ "nvidia-ml-py" ];
+  pythonRelaxDeps = [
+    "nvidia-ml-py"
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
 
   propagatedBuildInputs = [
     blessed
@@ -33,11 +41,14 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "gpustat" ];
+  pythonImportsCheck = [
+    "gpustat"
+  ];
 
   meta = with lib; {
     description = "A simple command-line utility for querying and monitoring GPU status";
     homepage = "https://github.com/wookayin/gpustat";
+    changelog = "https://github.com/wookayin/gpustat/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ billhuang ];
   };
