From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/69] pythonPackages:google_cloud_storage: 1.33.0 -> 1.35.0
Date: Wed, 06 Jan 2021 00:45:19 +0000
Message-ID: <108536.patch.f92290880731@nixpkgs.nixlore.dev>
In-Reply-To: <108536@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536/commits/f922908807318122ddb3e7263cd725cdccb98bda
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google_cloud_storage/default.nix          | 48 ++++++++++++-------
 1 file changed, 32 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/google_cloud_storage/default.nix b/pkgs/development/python-modules/google_cloud_storage/default.nix
index a1b572db11e5..6bb734c98762 100644
--- a/pkgs/development/python-modules/google_cloud_storage/default.nix
+++ b/pkgs/development/python-modules/google_cloud_storage/default.nix
@@ -1,48 +1,64 @@
-{ lib, buildPythonPackage, fetchPypi, pytestCheckHook, pythonOlder
-, google_api_core, google_auth, google-cloud-iam, google_cloud_core
-, google_cloud_kms, google_cloud_testutils, google_resumable_media, mock
-, requests }:
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, google_auth
+, google_cloud_iam
+, google_cloud_core
+, google_cloud_kms
+, google_cloud_testutils
+, google_resumable_media
+, mock
+}:
 
 buildPythonPackage rec {
   pname = "google-cloud-storage";
-  version = "1.33.0";
+  version = "1.35.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "900ba027bdee6b97f21cd22d1db3d1a6233ede5de2db4754db860438bdad72d2";
+    sha256 = "17kal75wmyjpva7g04cb9yg7qbyrgwfn575z4gqijd4gz2r0sp2m";
   };
 
-  disabled = pythonOlder "3.5";
-
   propagatedBuildInputs = [
-    google_api_core
     google_auth
     google_cloud_core
     google_resumable_media
-    requests
   ];
+
   checkInputs = [
-    google-cloud-iam
+    google_cloud_iam
     google_cloud_kms
     google_cloud_testutils
     mock
     pytestCheckHook
   ];
 
-  # disable tests which require credentials
-  disabledTests = [ "create" "get" "post" "test_build_api_url" ];
+  # disable tests which require credentials and network access
+  disabledTests = [
+    "create"
+    "download"
+    "get"
+    "post"
+    "test_build_api_url"
+  ];
+
+  pytestFlagsArray = [
+    "--ignore=tests/unit/test_bucket.py"
+    "--ignore=tests/system/test_system.py"
+  ];
 
   # prevent google directory from shadowing google imports
-  # remove tests which require credentials
   preCheck = ''
     rm -r google
-    rm tests/system/test_system.py tests/unit/test_client.py
   '';
 
+  pythonImportsCheck = [ "google.cloud.storage" ];
+
   meta = with lib; {
     description = "Google Cloud Storage API client library";
     homepage = "https://github.com/googleapis/python-storage";
     license = licenses.asl20;
-    maintainers = with maintainers; [ costrouc ];
+    maintainers = with maintainers; [ SuperSandro2000 ];
   };
 }
