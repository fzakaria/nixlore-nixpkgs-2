From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azurePkgs: ensure azure namespace is specified
Date: Mon, 04 Apr 2022 22:43:54 +0000
Message-ID: <167248.patch.f80fce480724@nixpkgs.nixlore.dev>
In-Reply-To: <167248@nixpkgs.nixlore.dev>
References: <167248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167248/commits/f80fce4807244d322a15067c623b7f9cd066179e
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-common/default.nix   | 6 ++----
 pkgs/development/python-modules/azure-keyvault/default.nix | 2 ++
 pkgs/tools/admin/azure-cli/python-packages.nix             | 5 +++--
 3 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/azure-common/default.nix b/pkgs/development/python-modules/azure-common/default.nix
index 2312df1cafaf..417cbbd2ded2 100644
--- a/pkgs/development/python-modules/azure-common/default.nix
+++ b/pkgs/development/python-modules/azure-common/default.nix
@@ -23,12 +23,10 @@ buildPythonPackage rec {
     azure-nspkg
   ] ++ lib.optionals (!isPy3k) [ setuptools ]; # need for namespace lookup
 
-  postInstall = if isPy3k then "" else ''
-    echo "__import__('pkg_resources').declare_namespace(__name__)" >> "$out/lib/${python.libPrefix}"/site-packages/azure/__init__.py
-  '';
-
   doCheck = false;
 
+  pythonNamespaces = [ "azure" ];
+
   meta = with lib; {
     description = "This is the Microsoft Azure common code";
     homepage = "https://github.com/Azure/azure-sdk-for-python";
diff --git a/pkgs/development/python-modules/azure-keyvault/default.nix b/pkgs/development/python-modules/azure-keyvault/default.nix
index 4fedfd4cbf55..048e259657d8 100644
--- a/pkgs/development/python-modules/azure-keyvault/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage rec {
     "azure.keyvault.secrets"
   ];
 
+  pythonNamespaces = [ "azure.keyvault" ];
+
   meta = with lib; {
     description = "This is the Microsoft Azure Key Vault Client Library";
     homepage = "https://github.com/Azure/azure-sdk-for-python";
diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
index d27805bb257e..5a5bc8d59523 100644
--- a/pkgs/tools/admin/azure-cli/python-packages.nix
+++ b/pkgs/tools/admin/azure-cli/python-packages.nix
@@ -398,8 +398,9 @@ let
         propagatedBuildInputs = with self; [
           azure-common azure-nspkg msrest msrestazure cryptography
         ];
-        pythonNamespaces = [ "azure" ];
-        pythonImportsCheck = [ ];
+
+        pythonNamespaces = [ "azure.keyvault" ];
+        pythonImportsCheck = [ "azure.keyvault" ];
       });
 
       azure-keyvault-administration = super.azure-keyvault-administration.overridePythonAttrs(oldAttrs: rec {
