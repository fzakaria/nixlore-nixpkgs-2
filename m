From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.azure-containerregistry: update disabled
Date: Mon, 29 May 2023 05:04:52 +0000
Message-ID: <234735.patch.4183f2f73117@nixpkgs.nixlore.dev>
In-Reply-To: <234735@nixpkgs.nixlore.dev>
References: <234735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234735/commits/4183f2f731173ce03136ce307ac2d9fe587ded84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
- add missing input
---
 .../azure-containerregistry/default.nix       | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/azure-containerregistry/default.nix b/pkgs/development/python-modules/azure-containerregistry/default.nix
index c0dbea68422f..5bc1bde1ad83 100644
--- a/pkgs/development/python-modules/azure-containerregistry/default.nix
+++ b/pkgs/development/python-modules/azure-containerregistry/default.nix
@@ -1,13 +1,19 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
 , azure-core
 , msrest
 , msrestazure
+, isodate
 }:
 
 buildPythonPackage rec {
   pname = "azure-containerregistry";
   version = "1.1.0";
-  disabled = pythonOlder "3.6";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
@@ -15,13 +21,21 @@ buildPythonPackage rec {
     extension = "zip";
   };
 
-  propagatedBuildInputs = [ azure-core msrest msrestazure ];
+  propagatedBuildInputs = [
+    azure-core
+    msrest
+    msrestazure
+    isodate
+  ];
 
   # tests require azure-devtools which are not published (since 2020)
   # https://github.com/Azure/azure-sdk-for-python/blob/main/sdk/containerregistry/azure-containerregistry/dev_requirements.txt
   doCheck = false;
 
-  pythonImportsCheck = [ "azure.core" "azure.containerregistry" ];
+  pythonImportsCheck = [
+    "azure.core"
+    "azure.containerregistry"
+  ];
 
   meta = with lib; {
     description = "Microsoft Azure Container Registry client library for Python";
