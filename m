From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/69] pythonPackages.google_cloud_access_context_manager: Rename to fit other packages, cleanup
Date: Wed, 06 Jan 2021 00:44:51 +0000
Message-ID: <108536.patch.9711439698f4@nixpkgs.nixlore.dev>
In-Reply-To: <108536@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536/commits/9711439698f4be3ec4cf03cc93e2aa577285d7d1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 27 -------------------
 .../default.nix                               | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 28 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
 create mode 100644 pkgs/development/python-modules/google_cloud_access_context_manager/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix b/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
deleted file mode 100644
index 01f7bc9ce33e..000000000000
--- a/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder, google_api_core }:
-
-buildPythonPackage rec {
-  pname = "google-cloud-access-context-manager";
-  version = "0.1.2";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1qy7wv1xn7g3x5z0vvv0pwmxhin4hw2m9fs9iklnghy00vg37v0b";
-  };
-
-  disabled = pythonOlder "3.5";
-
-  propagatedBuildInputs = [ google_api_core ];
-
-  # No tests in repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "google.identity.accesscontextmanager" ];
-
-  meta = with lib; {
-    description = "Protobufs for Google Access Context Manager.";
-    homepage = "https://github.com/googleapis/python-access-context-manager";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ austinbutler ];
-  };
-}
diff --git a/pkgs/development/python-modules/google_cloud_access_context_manager/default.nix b/pkgs/development/python-modules/google_cloud_access_context_manager/default.nix
new file mode 100644
index 000000000000..82ba8a7fdcb4
--- /dev/null
+++ b/pkgs/development/python-modules/google_cloud_access_context_manager/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildPythonPackage, fetchPypi, pythonOlder, google_api_core }:
+
+buildPythonPackage rec {
+  pname = "google-cloud-access-context-manager";
+  version = "0.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1qy7wv1xn7g3x5z0vvv0pwmxhin4hw2m9fs9iklnghy00vg37v0b";
+  };
+
+  propagatedBuildInputs = [ google_api_core ];
+
+  # No tests in repo
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "google.identity.accesscontextmanager"
+  ];
+
+  meta = with lib; {
+    description = "Protobufs for Google Access Context Manager.";
+    homepage = "https://github.com/googleapis/python-access-context-manager";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ austinbutler SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71fc72bbd5a9..fe0a1555036d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2525,7 +2525,7 @@ in {
 
   google-auth-oauthlib = callPackage ../development/python-modules/google-auth-oauthlib { };
 
-  google-cloud-access-context-manager = callPackage ../development/python-modules/google-cloud-access-context-manager { };
+  google_cloud_access_context_manager = callPackage ../development/python-modules/google_cloud_access_context_manager { };
 
   google_cloud_asset = callPackage ../development/python-modules/google_cloud_asset { };
 
