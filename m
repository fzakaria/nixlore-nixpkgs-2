From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-cosmos: 3.2.0 -> 4.2.0
Date: Fri, 29 Apr 2022 17:58:59 +0000
Message-ID: <170929.patch.d29b9ffbaa92@nixpkgs.nixlore.dev>
In-Reply-To: <170929@nixpkgs.nixlore.dev>
References: <170929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170929/commits/d29b9ffbaa92b5eeed07d9c406aa31ae756fdbec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-cosmos/default.nix   | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/azure-cosmos/default.nix b/pkgs/development/python-modules/azure-cosmos/default.nix
index 9cbbd8e64b06..5edefc7122cf 100644
--- a/pkgs/development/python-modules/azure-cosmos/default.nix
+++ b/pkgs/development/python-modules/azure-cosmos/default.nix
@@ -1,24 +1,32 @@
-{ buildPythonPackage
-, lib
+{ lib
+, azure-core
+, buildPythonPackage
 , fetchPypi
-, six
-, requests
+, pythonOlder
 }:
 
 buildPythonPackage rec {
-  version = "3.2.0";
   pname = "azure-cosmos";
+  version = "4.2.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4f77cc558fecffac04377ba758ac4e23f076dc1c54e2cf2515f85bc15cbde5c6";
+    extension = "zip";
+    hash = "sha256-hnGR+llmRGEB98o4NPIwYKhXNdC2YDA8o1OGSUXVcrY=";
   };
 
-  propagatedBuildInputs = [ six requests ];
+  propagatedBuildInputs = [
+    azure-core
+  ];
 
-  pythonNamespaces = [ "azure" ];
+  pythonNamespaces = [
+    "azure"
+  ];
 
-  # requires an active Azure Cosmos service
+  # Requires an active Azure Cosmos service
   doCheck = false;
 
   meta = with lib; {
