From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohttp-socks: 0.6.0 -> 0.7.1
Date: Sat, 04 Dec 2021 15:13:20 +0000
Message-ID: <148599.patch.bdcb21ca0d41@nixpkgs.nixlore.dev>
In-Reply-To: <148599@nixpkgs.nixlore.dev>
References: <148599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148599/commits/bdcb21ca0d41752feeced23e517ceb02b2353c3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-socks/default.nix  | 31 ++++++++++++++-----
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-socks/default.nix b/pkgs/development/python-modules/aiohttp-socks/default.nix
index 4e75f56a8dab..e16f11c504ad 100644
--- a/pkgs/development/python-modules/aiohttp-socks/default.nix
+++ b/pkgs/development/python-modules/aiohttp-socks/default.nix
@@ -1,25 +1,42 @@
-{ lib, fetchPypi, buildPythonPackage, pythonOlder, aiohttp, python-socks, attrs }:
+{ lib
+, aiohttp
+, attrs
+, buildPythonPackage
+, fetchPypi
+, python-socks
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "aiohttp-socks";
-  version = "0.6.0";
+  version = "0.7.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit version;
     pname = "aiohttp_socks";
-    sha256 = "04w010bvi719ifpc3sshav95k10hf9nq8czn9yglkj206yxcypdr";
+    sha256 = "sha256-IhXKxIke8/oUt9YA7TQ+0PCmcMI7EOQUKqhis9sgNBo=";
   };
 
-  propagatedBuildInputs = [ aiohttp attrs python-socks ];
+  propagatedBuildInputs = [
+    aiohttp
+    attrs
+    python-socks
+  ];
 
   # Checks needs internet access
   doCheck = false;
 
-  disabled = pythonOlder "3.5.3";
+  pythonImportsCheck = [
+    "aiohttp_socks"
+  ];
 
-  meta = {
+  meta = with lib; {
     description = "SOCKS proxy connector for aiohttp";
-    license = lib.licenses.asl20;
+    license = licenses.asl20;
     homepage = "https://github.com/romis2012/aiohttp-socks";
+    maintainers = with maintainers; [ fab ];
   };
 }
