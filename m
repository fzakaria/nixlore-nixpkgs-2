From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/69] pythonPackages.google_cloud_asset: Fix dependencies, cleanup
Date: Wed, 06 Jan 2021 00:44:56 +0000
Message-ID: <108536.patch.b87af9c1b0ca@nixpkgs.nixlore.dev>
In-Reply-To: <108536@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536/commits/b87af9c1b0ca1fcb40ee23c85d4f7b5a5b54306f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google_cloud_asset/default.nix            | 43 ++++++++++++++-----
 1 file changed, 33 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/google_cloud_asset/default.nix b/pkgs/development/python-modules/google_cloud_asset/default.nix
index 87b1fdf8fc9d..062d47eb5bdb 100644
--- a/pkgs/development/python-modules/google_cloud_asset/default.nix
+++ b/pkgs/development/python-modules/google_cloud_asset/default.nix
@@ -1,6 +1,19 @@
-{ stdenv, buildPythonPackage, fetchPypi, pythonOlder, grpc_google_iam_v1
-, google_api_core, google-cloud-access-context-manager, google-cloud-org-policy
-, libcst, proto-plus, pytest, pytest-asyncio, pytestCheckHook, mock }:
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, grpc_google_iam_v1
+, google_api_core
+, google_cloud_access_context_manager
+, google_cloud_org_policy
+, google_cloud_os_config
+, libcst
+, proto-plus
+, pytest
+, pytest-asyncio
+, pytestCheckHook
+, mock
+}:
 
 buildPythonPackage rec {
   pname = "google-cloud-asset";
@@ -8,27 +21,37 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1cf1b8a102eea8cec65eb07bef51dc15c1136cfc8564ea7fc5a39465b8f20017";
+    sha256 = "05q0yaw6b553qmzylr45zin17h8mvi8yyyxhbv3cxa7f0ahviw8w";
   };
 
-  disabled = pythonOlder "3.6";
-
-  checkInputs = [ mock pytest-asyncio pytestCheckHook ];
-  disabledTests = [ "asset_service_transport_auth_adc" ];
   propagatedBuildInputs = [
     grpc_google_iam_v1
     google_api_core
-    google-cloud-access-context-manager
-    google-cloud-org-policy
+    google_cloud_access_context_manager
+    google_cloud_org_policy
+    google_cloud_os_config
     libcst
     proto-plus
   ];
 
+  checkInputs = [ mock pytest-asyncio pytestCheckHook ];
+
   # Remove tests intended to be run in VPC
   preCheck = ''
     rm -rf tests/system
   '';
 
+  disabledTests = [ "asset_service_transport_auth_adc" ];
+
+  pythonImportsCheck = [
+    "google.cloud.asset"
+    "google.cloud.asset_v1"
+    "google.cloud.asset_v1p1beta1"
+    "google.cloud.asset_v1p2beta1"
+    "google.cloud.asset_v1p4beta1"
+    "google.cloud.asset_v1p5beta1"
+  ];
+
   meta = with stdenv.lib; {
     description = "Python Client for Google Cloud Asset API";
     homepage = "https://github.com/googleapis/python-asset";
