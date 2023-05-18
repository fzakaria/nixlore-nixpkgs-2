From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.azure-datalake-store: 0.0.52 -> 0.0.53
Date: Thu, 18 May 2023 17:29:49 +0000
Message-ID: <232665.patch.4a471873e3ea@nixpkgs.nixlore.dev>
In-Reply-To: <232665@nixpkgs.nixlore.dev>
References: <232665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232665/commits/4a471873e3ea7d5b57d4abf2b637133f8fc39033
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-datalake-store/default.nix          | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/azure-datalake-store/default.nix b/pkgs/development/python-modules/azure-datalake-store/default.nix
index b201b39d52db..7dcf5c8b7398 100644
--- a/pkgs/development/python-modules/azure-datalake-store/default.nix
+++ b/pkgs/development/python-modules/azure-datalake-store/default.nix
@@ -1,30 +1,30 @@
 { lib
+, adal
+, azure-common
 , buildPythonPackage
 , fetchPypi
+, msal
+, pythonOlder
 , requests
-, adal
-, azure-common
-, futures ? null
-, pathlib2
-, isPy3k
 }:
 
 buildPythonPackage rec {
   pname = "azure-datalake-store";
-  version = "0.0.52";
+  version = "0.0.53";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "4198ddb32614d16d4502b43d5c9739f81432b7e0e4d75d30e05149fe6007fea2";
+    sha256 = "sha256-BbbeYu4/KgpuaUHmkzt5K4AMPn9v/OL8MkvBmHV1c5M=";
   };
 
   propagatedBuildInputs = [
-    requests
     adal
     azure-common
-  ] ++ lib.optionals (!isPy3k) [
-    futures
-    pathlib2
+    msal
+    requests
   ];
 
   # has no tests
