From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/69] pythonPackages.google_cloud_asset: Fix dependencies, cleanups
Date: Wed, 06 Jan 2021 00:45:40 +0000
Message-ID: <108536.patch.d09275671a5c@nixpkgs.nixlore.dev>
In-Reply-To: <108536@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536/commits/d09275671a5c73325237ee846063790c28713d3e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google_cloud_asset/default.nix   | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/google_cloud_asset/default.nix b/pkgs/development/python-modules/google_cloud_asset/default.nix
index 062d47eb5bdb..79a47bb5096f 100644
--- a/pkgs/development/python-modules/google_cloud_asset/default.nix
+++ b/pkgs/development/python-modules/google_cloud_asset/default.nix
@@ -1,12 +1,12 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
 , grpc_google_iam_v1
 , google_api_core
 , google_cloud_access_context_manager
 , google_cloud_org_policy
 , google_cloud_os_config
+, google_cloud_testutils
 , libcst
 , proto-plus
 , pytest
@@ -34,14 +34,7 @@ buildPythonPackage rec {
     proto-plus
   ];
 
-  checkInputs = [ mock pytest-asyncio pytestCheckHook ];
-
-  # Remove tests intended to be run in VPC
-  preCheck = ''
-    rm -rf tests/system
-  '';
-
-  disabledTests = [ "asset_service_transport_auth_adc" ];
+  checkInputs = [ google_cloud_testutils mock pytest-asyncio pytestCheckHook ];
 
   pythonImportsCheck = [
     "google.cloud.asset"
@@ -56,6 +49,6 @@ buildPythonPackage rec {
     description = "Python Client for Google Cloud Asset API";
     homepage = "https://github.com/googleapis/python-asset";
     license = licenses.asl20;
-    maintainers = [ maintainers.costrouc ];
+    maintainers = with maintainers; [ SuperSandro2000 ];
   };
 }
