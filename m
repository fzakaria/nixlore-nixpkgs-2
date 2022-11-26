From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.trainer: use torch source builds
Date: Sat, 26 Nov 2022 22:25:18 +0000
Message-ID: <203136.patch.ef2f334f6cca@nixpkgs.nixlore.dev>
In-Reply-To: <203136@nixpkgs.nixlore.dev>
References: <203136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203136/commits/ef2f334f6ccaa98933eeab10d7a4c5a00964abef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary versions are not cached on hydra due to their output size
exceeding the limit.
---
 .../python-modules/trainer/default.nix        | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/trainer/default.nix b/pkgs/development/python-modules/trainer/default.nix
index 627c21ee4bf0..c1a5478fe99e 100644
--- a/pkgs/development/python-modules/trainer/default.nix
+++ b/pkgs/development/python-modules/trainer/default.nix
@@ -6,13 +6,13 @@
 
 , coqpit
 , fsspec
-, torch-bin
+, soundfile
+, torch
 , tensorboardx
 , protobuf
 
 , pytestCheckHook
-, soundfile
-, torchvision-bin
+, torchvision
 }:
 
 let
@@ -37,18 +37,21 @@ buildPythonPackage {
   propagatedBuildInputs = [
     coqpit
     fsspec
-    torch-bin
+    torch
     soundfile
     tensorboardx
     protobuf
   ];
 
-  # only one test and that requires training data from the internet
-  doCheck = false;
-
   checkInputs = [
     pytestCheckHook
-    torchvision-bin
+    torchvision
+  ];
+
+  disabledTests = [
+    # tries to download training data
+    "test_train_mnist"
+    "test_continue_train"
   ];
 
   pythonImportsCheck = [
