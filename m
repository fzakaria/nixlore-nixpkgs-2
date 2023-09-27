From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.dvc-s3: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:56 +0000
Message-ID: <257527.patch.4fa991140f02@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/4fa991140f02050c4588f7b60465dbbb2ed91378
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-s3/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dvc-s3/default.nix b/pkgs/development/python-modules/dvc-s3/default.nix
index ca4fe5a810d0..6c983e376dfd 100644
--- a/pkgs/development/python-modules/dvc-s3/default.nix
+++ b/pkgs/development/python-modules/dvc-s3/default.nix
@@ -1,4 +1,5 @@
 { lib
+, packaging
 , aiobotocore
 , boto3
 , buildPythonPackage
@@ -30,7 +31,12 @@ buildPythonPackage rec {
   nativeBuildInputs = [ setuptools-scm pythonRelaxDepsHook ];
 
   propagatedBuildInputs = [
-    aiobotocore boto3 dvc-objects flatten-dict s3fs
+    packaging
+    aiobotocore
+    boto3
+    dvc-objects
+    flatten-dict
+    s3fs
   ];
 
   # Network access is needed for tests
