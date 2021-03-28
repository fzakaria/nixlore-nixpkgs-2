From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-dynamodb-lock: init at 0.9.3
Date: Sun, 28 Mar 2021 05:00:14 +0000
Message-ID: <117862.patch.386957b291e3@nixpkgs.nixlore.dev>
In-Reply-To: <117862@nixpkgs.nixlore.dev>
References: <117862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117862/commits/386957b291e30c1a34fc6e3343b1aa2ab2f56ee7
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-dynamodb-lock/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-dynamodb-lock/default.nix

diff --git a/pkgs/development/python-modules/python-dynamodb-lock/default.nix b/pkgs/development/python-modules/python-dynamodb-lock/default.nix
new file mode 100644
index 000000000000..e02ba33282d3
--- /dev/null
+++ b/pkgs/development/python-modules/python-dynamodb-lock/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchpatch
+, boto3
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "python-dynamodb-lock";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "whatnick";
+    repo = "python_dynamodb_lock";
+    rev = "v${version}";
+    sha256 = "1jpn8mpxzx00cm9gm8z40rh0j0iw5akrm02qc8cd9v8z8dj7ysjf";
+  };
+
+  patches = [
+    # Fixes compatibility of the test suite with python3.9
+    (fetchpatch {
+      url = "https://github.com/rmcgibbo/python_dynamodb_lock/commit/35a77d79b4b8afc6d3947af3110de05be83e0c19.patch";
+      sha256 = "0jfwd01vcgszqp4mml7rzsaxnns48j5n2cfphqr07f1cw0gbs41c";
+    })
+  ];
+
+  propagatedBuildInputs = [ boto3 ];
+  checkInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "python_dynamodb_lock" ];
+
+  meta = with lib; {
+    description = "Python package that emulates the dynamodb-lock-client java library from awslabs";
+    homepage = "https://github.com/whatnick/python_dynamodb_lock";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ rmcgibbo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2875eca59b3a..f3b66f41d535 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6653,6 +6653,8 @@ in {
 
   python-dotenv = callPackage ../development/python-modules/python-dotenv { };
 
+  python-dynamodb-lock = callPackage ../development/python-modules/python-dynamodb-lock { };
+
   python-editor = callPackage ../development/python-modules/python-editor { };
 
   pythonefl = callPackage ../development/python-modules/python-efl { };
