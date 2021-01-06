From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/69] pythonPackages.google_cloud_org_policy: Rename to fit other packages
Date: Wed, 06 Jan 2021 00:44:53 +0000
Message-ID: <108536.patch.094127b5c92f@nixpkgs.nixlore.dev>
In-Reply-To: <108536@nixpkgs.nixlore.dev>
References: <108536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108536/commits/094127b5c92f6c8f17348a521867ca0eec28a876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-org-policy/default.nix       | 27 -------------------
 .../google_cloud_org_policy/default.nix       | 25 +++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 26 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/development/python-modules/google-cloud-org-policy/default.nix
 create mode 100644 pkgs/development/python-modules/google_cloud_org_policy/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-org-policy/default.nix b/pkgs/development/python-modules/google-cloud-org-policy/default.nix
deleted file mode 100644
index 39cc0dc9c24b..000000000000
--- a/pkgs/development/python-modules/google-cloud-org-policy/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder, google_api_core }:
-
-buildPythonPackage rec {
-  pname = "google-cloud-org-policy";
-  version = "0.1.2";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0ncgcnbvmgqph54yh2pjx2hh82gnkhsrw5yirp4wlf7jclh6j9xh";
-  };
-
-  disabled = pythonOlder "3.5";
-
-  propagatedBuildInputs = [ google_api_core ];
-
-  # No tests in repo
-  doCheck = false;
-
-  pythonImportsCheck = [ "google.cloud.orgpolicy" ];
-
-  meta = with lib; {
-    description = "Protobufs for Google Cloud Organization Policy.";
-    homepage = "https://github.com/googleapis/python-org-policy";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ austinbutler ];
-  };
-}
diff --git a/pkgs/development/python-modules/google_cloud_org_policy/default.nix b/pkgs/development/python-modules/google_cloud_org_policy/default.nix
new file mode 100644
index 000000000000..4a84053ec604
--- /dev/null
+++ b/pkgs/development/python-modules/google_cloud_org_policy/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchPypi, pythonOlder, google_api_core }:
+
+buildPythonPackage rec {
+  pname = "google-cloud-org-policy";
+  version = "0.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ncgcnbvmgqph54yh2pjx2hh82gnkhsrw5yirp4wlf7jclh6j9xh";
+  };
+
+  propagatedBuildInputs = [ google_api_core ];
+
+  # No tests in repo
+  doCheck = false;
+
+  pythonImportsCheck = [ "google.cloud.orgpolicy" ];
+
+  meta = with lib; {
+    description = "Protobufs for Google Cloud Organization Policy.";
+    homepage = "https://github.com/googleapis/python-org-policy";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ austinbutler ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e9ebf1e188d6..39744a5feb24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2565,7 +2565,7 @@ in {
 
   google_cloud_monitoring = callPackage ../development/python-modules/google_cloud_monitoring { };
 
-  google-cloud-org-policy = callPackage ../development/python-modules/google-cloud-org-policy { };
+  google_cloud_org_policy = callPackage ../development/python-modules/google_cloud_org_policy { };
 
   google_cloud_pubsub = callPackage ../development/python-modules/google_cloud_pubsub { };
 
