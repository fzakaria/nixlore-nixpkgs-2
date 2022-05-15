From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.pytorch-lightning: unbreak
Date: Sun, 15 May 2022 01:31:54 +0000
Message-ID: <173079.patch.291a12d9a77c@nixpkgs.nixlore.dev>
In-Reply-To: <173079@nixpkgs.nixlore.dev>
References: <173079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173079/commits/291a12d9a77cf516afb0749cdb84389d95379e81
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...torchmetrics dependency was missing
---
 .../python-modules/pytorch-lightning/default.nix      | 11 +++++++++++
 .../python-modules/torchmetrics/default.nix           |  2 ++
 2 files changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
index d3c9a9655159..4e32226fe79a 100644
--- a/pkgs/development/python-modules/pytorch-lightning/default.nix
+++ b/pkgs/development/python-modules/pytorch-lightning/default.nix
@@ -3,10 +3,13 @@
 , fetchFromGitHub
 , isPy27
 , future
+, fsspec
+, packaging
 , pytestCheckHook
 , pytorch
 , pyyaml
 , tensorboard
+, torchmetrics
 , tqdm }:
 
 buildPythonPackage rec {
@@ -22,11 +25,19 @@ buildPythonPackage rec {
     sha256 = "sha256-GP6/VZuRv8dS5wKQW7RbtOSa2vV9Af2Jp+ioEW3bIgc=";
   };
 
+  postPatch = ''
+    sed -i '/setuptools==/d' requirements.txt
+    sed -i 's/pyDeprecate==/pyDeprecate>=/' requirements.txt
+  '';
+
   propagatedBuildInputs = [
+    packaging
     future
+    fsspec
     pytorch
     pyyaml
     tensorboard
+    torchmetrics
     tqdm
   ];
 
diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
index fc2f6cf75356..ddccb4d78657 100644
--- a/pkgs/development/python-modules/torchmetrics/default.nix
+++ b/pkgs/development/python-modules/torchmetrics/default.nix
@@ -10,6 +10,7 @@
 , pytorch
 , pytestCheckHook
 , torchmetrics
+, pytorch-lightning
 }:
 
 let
@@ -37,6 +38,7 @@ buildPythonPackage {
   ];
 
   checkInputs = [
+    pytorch-lightning
     scikit-learn
     scikitimage
     cloudpickle
