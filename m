From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.azure-cosmos: 3.2.0 -> 4.2.0
Date: Fri, 11 Aug 2023 18:31:42 +0000
Message-ID: <248568.patch.26d5ad058c76@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/26d5ad058c7686b9a8e4037f0692e99b5a73f16b
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-cosmos/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-cosmos/default.nix b/pkgs/development/python-modules/azure-cosmos/default.nix
index 9cbbd8e64b06..22abdaba23bd 100644
--- a/pkgs/development/python-modules/azure-cosmos/default.nix
+++ b/pkgs/development/python-modules/azure-cosmos/default.nix
@@ -3,18 +3,20 @@
 , fetchPypi
 , six
 , requests
+, azure-core
 }:
 
 buildPythonPackage rec {
-  version = "3.2.0";
+  version = "4.2.0";
   pname = "azure-cosmos";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4f77cc558fecffac04377ba758ac4e23f076dc1c54e2cf2515f85bc15cbde5c6";
+    extension = "zip";
+    sha256 = "867191fa5966446101f7ca3834f23060a85735d0b660303ca353864945d572b6";
   };
 
-  propagatedBuildInputs = [ six requests ];
+  propagatedBuildInputs = [ six requests azure-core ];
 
   pythonNamespaces = [ "azure" ];
 
