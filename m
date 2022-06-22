From: "Sreekara Chelamalla" <sreec@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-encryption-sdk-python: init at 3.1.1
Date: Wed, 22 Jun 2022 07:36:12 +0000
Message-ID: <178541.patch.02cc880a0ccc@nixpkgs.nixlore.dev>
In-Reply-To: <178541@nixpkgs.nixlore.dev>
References: <178541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178541/commits/02cc880a0ccc6d8eaa0b649c4fda73e75faa415d
X-GitHub-Login: pathway27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aws-encryption-sdk/default.nix            | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/aws-encryption-sdk/default.nix

diff --git a/pkgs/development/python-modules/aws-encryption-sdk/default.nix b/pkgs/development/python-modules/aws-encryption-sdk/default.nix
new file mode 100644
index 000000000000..70661fa41f89
--- /dev/null
+++ b/pkgs/development/python-modules/aws-encryption-sdk/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, wrapt
+, cryptography
+, attrs
+, boto3
+, pytestCheckHook
+, pytest-mock
+, mock
+}:
+
+buildPythonPackage rec {
+  pname = "aws-encryption-sdk";
+  version = "3.1.1";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0qwmgwzhakb8xdby97vafg3rcll0zlvx0kdymhf6p3f6iw0vypwd";
+  };
+
+  propagatedBuildInputs = [
+    wrapt
+    cryptography
+    attrs
+    boto3
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+    mock
+  ];
+
+  disabledTestPaths = [
+    # All of these (save one in the wildchar) requires a AWS token/credential
+    "examples/test/*.py"
+    "test/integration/test_i_thread_safety.py"
+    "test/integration/test_i_aws_encrytion_sdk_client.py"
+  ];
+
+  disabledTests = [
+    # touches network
+    "KMS key provider"
+    # requires AWS credentials
+    "Simple JS encrypt"
+   ];
+
+  meta = {
+    description = "AWS Encryption SDK implementation for Python";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sree ];
+    homepage = "https://github.com/aws/aws-encryption-sdk-python";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c623e8dff792..f0e3b92f860f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -917,6 +917,8 @@ in {
 
   aws-adfs = callPackage ../development/python-modules/aws-adfs { };
 
+  aws-encryption-sdk = callPackage ../development/python-modules/aws-encryption-sdk { };
+
   aws-lambda-builders = callPackage ../development/python-modules/aws-lambda-builders { };
 
   aws-sam-translator = callPackage ../development/python-modules/aws-sam-translator { };
