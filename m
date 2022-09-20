From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.azure-keyvault-administration: disable on older Python releases
Date: Tue, 20 Sep 2022 16:56:41 +0000
Message-ID: <192103.patch.87e497452178@nixpkgs.nixlore.dev>
In-Reply-To: <192103@nixpkgs.nixlore.dev>
References: <192103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192103/commits/87e497452178831c5d5679ab476d60735987fd67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-keyvault-administration/default.nix | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault-administration/default.nix b/pkgs/development/python-modules/azure-keyvault-administration/default.nix
index 383d1070d358..eddb6f05ad0d 100644
--- a/pkgs/development/python-modules/azure-keyvault-administration/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault-administration/default.nix
@@ -1,32 +1,43 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
 , azure-common
 , azure-core
 , msrest
+, six
 }:
 
 buildPythonPackage rec {
   pname = "azure-keyvault-administration";
   version = "4.2.0";
-  disabled = isPy27;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "sha256-2Xuyx1dAJRgiDEetQu1qnzTua7l/G5eSWOTI/UI/z00=";
+    hash = "sha256-2Xuyx1dAJRgiDEetQu1qnzTua7l/G5eSWOTI/UI/z00=";
   };
 
   propagatedBuildInputs = [
     azure-common
     azure-core
     msrest
+    six
   ];
 
   # no tests in pypi tarball
   doCheck = false;
 
-  pythonNamespaces = [ "azure.keyvault" ];
+  pythonNamespaces = [
+    "azure.keyvault"
+  ];
 
-  pythonImportsCheck = [ "azure.keyvault.administration" ];
+  pythonImportsCheck = [
+    "azure.keyvault.administration"
+  ];
 
   meta = with lib; {
     description = "Microsoft Azure Key Vault Administration Client Library for Python";
