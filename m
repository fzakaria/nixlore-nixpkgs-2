From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] pythonPackages.googleapis-common-protos: normalise package name
Date: Fri, 05 Mar 2021 15:24:53 +0000
Message-ID: <115197.patch.ba5b0e244590@nixpkgs.nixlore.dev>
In-Reply-To: <115197@nixpkgs.nixlore.dev>
References: <115197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115197/commits/ba5b0e244590c3f1c47dd14524d89e43039e0342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-api-core/default.nix               |  4 +-
 .../googleapis-common-protos/default.nix      | 37 +++++++++++++++++++
 .../googleapis_common_protos/default.nix      | 37 -------------------
 .../grpc_google_iam_v1/default.nix            |  4 +-
 .../python-modules/proto-plus/default.nix     |  4 +-
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/python-modules/googleapis-common-protos/default.nix
 delete mode 100644 pkgs/development/python-modules/googleapis_common_protos/default.nix

diff --git a/pkgs/development/python-modules/google-api-core/default.nix b/pkgs/development/python-modules/google-api-core/default.nix
index 74d74d51c49d..5c684ca126e9 100644
--- a/pkgs/development/python-modules/google-api-core/default.nix
+++ b/pkgs/development/python-modules/google-api-core/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , google-auth
-, googleapis_common_protos
+, googleapis-common-protos
 , grpcio
 , protobuf
 , pytz
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    googleapis_common_protos
+    googleapis-common-protos
     google-auth
     grpcio
     protobuf
diff --git a/pkgs/development/python-modules/googleapis-common-protos/default.nix b/pkgs/development/python-modules/googleapis-common-protos/default.nix
new file mode 100644
index 000000000000..898971629ae0
--- /dev/null
+++ b/pkgs/development/python-modules/googleapis-common-protos/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, grpc
+, protobuf
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "googleapis-common-protos";
+  version = "1.52.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0lakcsd35qm5x4visvw6z5f1niasv9a0mjyf2bd98wqi0z41c1sn";
+  };
+
+  propagatedBuildInputs = [ grpc protobuf ];
+
+  # does not contain tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "google.api"
+    "google.logging"
+    "google.longrunning"
+    "google.rpc"
+    "google.type"
+  ];
+
+  meta = with lib; {
+    description = "Common protobufs used in Google APIs";
+    homepage = "https://github.com/googleapis/python-api-common-protos";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/development/python-modules/googleapis_common_protos/default.nix b/pkgs/development/python-modules/googleapis_common_protos/default.nix
deleted file mode 100644
index 898971629ae0..000000000000
--- a/pkgs/development/python-modules/googleapis_common_protos/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, grpc
-, protobuf
-, pytestCheckHook
-}:
-
-buildPythonPackage rec {
-  pname = "googleapis-common-protos";
-  version = "1.52.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0lakcsd35qm5x4visvw6z5f1niasv9a0mjyf2bd98wqi0z41c1sn";
-  };
-
-  propagatedBuildInputs = [ grpc protobuf ];
-
-  # does not contain tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "google.api"
-    "google.logging"
-    "google.longrunning"
-    "google.rpc"
-    "google.type"
-  ];
-
-  meta = with lib; {
-    description = "Common protobufs used in Google APIs";
-    homepage = "https://github.com/googleapis/python-api-common-protos";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/development/python-modules/grpc_google_iam_v1/default.nix b/pkgs/development/python-modules/grpc_google_iam_v1/default.nix
index 7291cd4b65e0..9a74206f02e0 100644
--- a/pkgs/development/python-modules/grpc_google_iam_v1/default.nix
+++ b/pkgs/development/python-modules/grpc_google_iam_v1/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , grpcio
-, googleapis_common_protos
+, googleapis-common-protos
 , pytest
 }:
 
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     sha256 = "0bfb5b56f648f457021a91c0df0db4934b6e0c300bd0f2de2333383fe958aa72";
   };
 
-  propagatedBuildInputs = [ grpcio googleapis_common_protos ];
+  propagatedBuildInputs = [ grpcio googleapis-common-protos ];
 
   # non-standard test format, and python3 will load local google folder first
   # but tests cannot be ran if google folder is removed or moved
diff --git a/pkgs/development/python-modules/proto-plus/default.nix b/pkgs/development/python-modules/proto-plus/default.nix
index cc9444098def..4784dcdfa2f1 100644
--- a/pkgs/development/python-modules/proto-plus/default.nix
+++ b/pkgs/development/python-modules/proto-plus/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , isPy3k
 , protobuf
-, googleapis_common_protos
+, googleapis-common-protos
 , pytestCheckHook
 , pytz
 }:
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ protobuf ];
 
-  checkInputs = [ pytestCheckHook pytz googleapis_common_protos ];
+  checkInputs = [ pytestCheckHook pytz googleapis-common-protos ];
 
   pythonImportsCheck = [ "proto" ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc77de9a88d1..d3dacdf42857 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2668,7 +2668,7 @@ in {
         };
       });
 
-  googleapis_common_protos = callPackage ../development/python-modules/googleapis_common_protos { };
+  googleapis-common-protos = callPackage ../development/python-modules/googleapis-common-protos { };
 
   google-apputils = callPackage ../development/python-modules/google-apputils { };
 
