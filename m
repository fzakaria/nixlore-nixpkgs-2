From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.localstack-client: init at 1.36
Date: Wed, 24 Aug 2022 05:06:02 +0000
Message-ID: <188118.patch.941c8b0032aa@nixpkgs.nixlore.dev>
In-Reply-To: <188118@nixpkgs.nixlore.dev>
References: <188118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188118/commits/941c8b0032aab1f779899db1bbb3229b69e0e461
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../localstack-client/default.nix             | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/localstack-client/default.nix

diff --git a/pkgs/development/python-modules/localstack-client/default.nix b/pkgs/development/python-modules/localstack-client/default.nix
new file mode 100644
index 000000000000..05e6c00e2268
--- /dev/null
+++ b/pkgs/development/python-modules/localstack-client/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, boto3
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "localstack-client";
+  version = "1.36";
+
+  src = fetchFromGitHub {
+    owner = "localstack";
+    repo = "localstack-python-client";
+    # Request for proper tags: https://github.com/localstack/localstack-python-client/issues/38
+    rev = "92229c02c5b3cd0cef006e99c3d47db15aefcb4f";
+    sha256 = "sha256-pbDpe/5o4YU/2UIi8YbhzhIlXigOb/M2vjW9DKcIxoI=";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+  ];
+
+  pythonImportsCheck = [
+    "localstack_client"
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Has trouble creating a socket
+    "test_session"
+  ];
+
+  # For tests
+  __darwinAllowLocalNetworking = true;
+
+  meta = with lib; {
+    description = "A lightweight Python client for LocalStack";
+    homepage = "https://github.com/localstack/localstack-python-client";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jonringer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b8c171eef81..8734ce09c501 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5282,6 +5282,8 @@ in {
 
   localimport = callPackage ../development/python-modules/localimport { };
 
+  localstack-client = callPackage ../development/python-modules/localstack-client { };
+
   localzone = callPackage ../development/python-modules/localzone { };
 
   locationsharinglib = callPackage ../development/python-modules/locationsharinglib { };
