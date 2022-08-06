From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add aws-encryption-sdk Python Package
Date: Sat, 06 Aug 2022 23:43:36 +0000
Message-ID: <178541.c1207298934@nixpkgs.nixlore.dev>
In-Reply-To: <178541@nixpkgs.nixlore.dev>
References: <178541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178541#issuecomment-1207298934
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty good for a first-time contributor!

Result of `nixpkgs-review pr 178541` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python310Packages.aws-encryption-sdk
- python39Packages.aws-encryption-sdk

For fun i ran throught the broken tests for you:
```patch
diff --git a/pkgs/development/python-modules/aws-encryption-sdk/default.nix b/pkgs/development/python-modules/aws-encryption-sdk/default.nix
index 04130472871..c60319d2b2a 100644
--- a/pkgs/development/python-modules/aws-encryption-sdk/default.nix
+++ b/pkgs/development/python-modules/aws-encryption-sdk/default.nix
@@ -6,6 +6,8 @@
 , cryptography
 , attrs
 , boto3
+, pytest-mock
+, mock
 }:

 buildPythonPackage rec {
@@ -26,6 +28,20 @@ buildPythonPackage rec {

   checkInputs = [
     pytestCheckHook
+    pytest-mock
+    mock
+  ];
+  disabledTestPaths = [
+    # All of these (save one in the wildchar) requires a AWS token/credential
+    "examples/test/*.py"
+    "test/integration/test_i_thread_safety.py"
+    "test/integration/test_i_aws_encrytion_sdk_client.py"
+  ];
+  disabledTests = [
+    # touches network
+    "KMS key provider"
+    # requires AWS credentials
+    "Simple JS encrypt"
   ];

   meta = {
@@ -35,5 +51,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/aws/aws-encryption-sdk-python";
   };

-  doCheck = false;
 }
```
