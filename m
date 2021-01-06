From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/69] pythonPackages.google_cloud_iam: Rename to fit other packages, cleanup
Date: Wed, 06 Jan 2021 00:44:52 +0000
Message-ID: <108536.patch.cb58e7539f5d@nixpkgs.nixlore.dev>
In-Reply-To: <108536@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536/commits/cb58e7539f5dc1579e323b814feb679f677e68e4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-iam/default.nix              | 22 -----------
 .../google_cloud_iam/default.nix              | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 38 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/development/python-modules/google-cloud-iam/default.nix
 create mode 100644 pkgs/development/python-modules/google_cloud_iam/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-iam/default.nix b/pkgs/development/python-modules/google-cloud-iam/default.nix
deleted file mode 100644
index 9d6120629380..000000000000
--- a/pkgs/development/python-modules/google-cloud-iam/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, pytestCheckHook, pythonOlder
-, google_api_core, libcst, mock, proto-plus, pytest-asyncio }:
-
-buildPythonPackage rec {
-  pname = "google-cloud-iam";
-  version = "2.0.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1zxsx5avs8njiyw32zvsx2yblmmiwxy771x334hbgmy0aqms4lak";
-  };
-
-  propagatedBuildInputs = [ google_api_core libcst proto-plus ];
-  checkInputs = [ mock pytestCheckHook pytest-asyncio ];
-
-  meta = with lib; {
-    description = "Google Cloud IAM API client library";
-    homepage = "https://github.com/googleapis/python-iam";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ austinbutler ];
-  };
-}
diff --git a/pkgs/development/python-modules/google_cloud_iam/default.nix b/pkgs/development/python-modules/google_cloud_iam/default.nix
new file mode 100644
index 000000000000..3f7224f6c806
--- /dev/null
+++ b/pkgs/development/python-modules/google_cloud_iam/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, pythonOlder
+, google_api_core
+, libcst
+, mock
+, proto-plus
+, pytest-asyncio
+}:
+
+buildPythonPackage rec {
+  pname = "google-cloud-iam";
+  version = "2.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1zxsx5avs8njiyw32zvsx2yblmmiwxy771x334hbgmy0aqms4lak";
+  };
+
+  propagatedBuildInputs = [ google_api_core libcst proto-plus ];
+
+  checkInputs = [ mock pytestCheckHook pytest-asyncio ];
+
+  pythonImportsCheck = [
+    "google.cloud.iam_credentials"
+    "google.cloud.iam_credentials_v1"
+  ];
+
+  meta = with lib; {
+    description = "IAM Service Account Credentials API client library";
+    homepage = "https://github.com/googleapis/python-iam";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ austinbutler SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe0a1555036d..e9ebf1e188d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2553,7 +2553,7 @@ in {
 
   google_cloud_firestore = callPackage ../development/python-modules/google_cloud_firestore { };
 
-  google-cloud-iam = callPackage ../development/python-modules/google-cloud-iam { };
+  google_cloud_iam = callPackage ../development/python-modules/google_cloud_iam { };
 
   google_cloud_iot = callPackage ../development/python-modules/google_cloud_iot { };
 
