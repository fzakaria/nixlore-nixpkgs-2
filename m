From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.aioprocessing: 2.0.0 -> 2.0.1
Date: Wed, 21 Sep 2022 12:58:04 +0000
Message-ID: <192244.patch.7afd5b20b2d6@nixpkgs.nixlore.dev>
In-Reply-To: <192244@nixpkgs.nixlore.dev>
References: <192244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192244/commits/7afd5b20b2d6c9e32ecc02d72b91eec4685ae395
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioprocessing/default.nix  | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aioprocessing/default.nix b/pkgs/development/python-modules/aioprocessing/default.nix
index a4571a79b05d..b09accb38b74 100644
--- a/pkgs/development/python-modules/aioprocessing/default.nix
+++ b/pkgs/development/python-modules/aioprocessing/default.nix
@@ -1,28 +1,37 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, flit-core
 , pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "aioprocessing";
-  version = "2.0.0";
+  version = "2.0.1";
+  format = "flit";
+
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "469dfb746e8c4e0c727ba135cfabf9e034c554f6a73c27f908bfe3625dd74b9e";
+    hash = "sha256-/gHHsaOMeBaGEdMEDnPZMDbDt8imSdY23J7Xo7ybG6I=";
   };
 
+  nativeBuildInputs = [
+    flit-core
+  ];
+
   # Tests aren't included in pypi package
   doCheck = false;
 
-  pythonImportsCheck = [ "aioprocessing" ];
+  pythonImportsCheck = [
+    "aioprocessing"
+  ];
 
-  meta = {
-    description = "A library that integrates the multiprocessing module with asyncio";
+  meta = with lib; {
+    description = "Library that integrates the multiprocessing module with asyncio";
     homepage = "https://github.com/dano/aioprocessing";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ uskudnik ];
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ uskudnik ];
   };
 }
