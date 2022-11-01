From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pytorch-lightning: 1.6.5 -> 1.8.0
Date: Tue, 01 Nov 2022 13:10:23 +0000
Message-ID: <198943.patch.e7f3f75df2aa@nixpkgs.nixlore.dev>
In-Reply-To: <198943@nixpkgs.nixlore.dev>
References: <198943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198943/commits/e7f3f75df2aa7596c74f7072eac751c132ea9e7c
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytorch-lightning/default.nix             | 31 ++++++-------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
index a2d8da399d28..0be1967a4520 100644
--- a/pkgs/development/python-modules/pytorch-lightning/default.nix
+++ b/pkgs/development/python-modules/pytorch-lightning/default.nix
@@ -1,39 +1,28 @@
 { lib
 , buildPythonPackage
-, fetchFromGitHub
+, fetchPypi
 , isPy27
-, future
-, fsspec
-, packaging
 , pytestCheckHook
-, torch
-, pyyaml
-, tensorboard
+, lightning-lite
+, lightning-utilities
 , torchmetrics
-, tqdm }:
+}:
 
 buildPythonPackage rec {
   pname = "pytorch-lightning";
-  version = "1.6.5";
+  version = "1.8.0";
 
   disabled = isPy27;
 
-  src = fetchFromGitHub {
-    owner = "PyTorchLightning";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-CgD5g5nhz2DI4gOQyPl8/Cq6wWHzL0ALgOB5SgUOgaI=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-3v+bx5eOzryPReiBre9l3I2fRVTojDsGT4BYfzKrFY0=";
   };
 
   propagatedBuildInputs = [
-    packaging
-    future
-    fsspec
-    torch
-    pyyaml
-    tensorboard
+    lightning-lite
+    lightning-utilities
     torchmetrics
-    tqdm
   ];
 
   checkInputs = [ pytestCheckHook ];
