From: "Chris Hammill" <cfhammill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytorch-lightning: fix build, add deps
Date: Tue, 12 Apr 2022 20:09:58 +0000
Message-ID: <168406.patch.f6827e1c4cb1@nixpkgs.nixlore.dev>
In-Reply-To: <168406@nixpkgs.nixlore.dev>
References: <168406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168406/commits/f6827e1c4cb1ed60cd32fe306724292b42b4eb4c
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds missing propagatedBuildInputs
pydeprecate: init at 0.3.1
torchmetrics: init at 0.7.3
---
 .../python-modules/pydeprecate/default.nix    | 24 +++++++++++++++
 .../pytorch-lightning/default.nix             |  9 +++++-
 .../python-modules/torchmetrics/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 4 files changed, 65 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/pydeprecate/default.nix
 create mode 100644 pkgs/development/python-modules/torchmetrics/default.nix

diff --git a/pkgs/development/python-modules/pydeprecate/default.nix b/pkgs/development/python-modules/pydeprecate/default.nix
new file mode 100644
index 000000000000..ffc9ebf60cc4
--- /dev/null
+++ b/pkgs/development/python-modules/pydeprecate/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "pydeprecate";
+  version = "0.3.1";
+  src = fetchPypi {
+    inherit version;
+    pname = "pyDeprecate";
+    sha256 = "+iaHCSTTR1Yhw0QEXCwBoWugNBE6kCYAx451s/rF9yw=";
+  };
+  checkInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Simple tooling for marking deprecated functions or classes and re-routing to the new successors’ instance.";
+    homepage = "https://borda.github.io/pyDeprecate/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cfhammill ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/pytorch-lightning/default.nix b/pkgs/development/python-modules/pytorch-lightning/default.nix
index d3c9a9655159..3ee8e157f6a7 100644
--- a/pkgs/development/python-modules/pytorch-lightning/default.nix
+++ b/pkgs/development/python-modules/pytorch-lightning/default.nix
@@ -7,7 +7,11 @@
 , pytorch
 , pyyaml
 , tensorboard
-, tqdm }:
+, tqdm
+, pydeprecate
+, torchmetrics
+, fsspec
+}:
 
 buildPythonPackage rec {
   pname = "pytorch-lightning";
@@ -28,6 +32,9 @@ buildPythonPackage rec {
     pyyaml
     tensorboard
     tqdm
+    pydeprecate
+    torchmetrics
+    fsspec
   ];
 
   checkInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
new file mode 100644
index 000000000000..067f0dc58475
--- /dev/null
+++ b/pkgs/development/python-modules/torchmetrics/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+, pytorch
+, pydeprecate
+, pytest
+, pytest-doctestplus
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "torchmetrics";
+  version = "0.7.3";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "h150Sm22PIh1cmDWPLgJGdA5hzSn9Fb46kGBuy25V9g=";
+  };
+  propagatedBuildInputs = [ numpy pytorch pydeprecate ];
+  checkInputs = [ pytest pytest-doctestplus pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Machine learning metrics for distributed, scalable PyTorch applications.";
+    homepage = "https://github.com/PyTorchLightning/metrics";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cfhammill ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b38c5873e380..2b4fb2192ed3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6299,6 +6299,8 @@ in {
 
   pycoolmasternet-async = callPackage ../development/python-modules/pycoolmasternet-async { };
 
+  pydeprecate = callPackage ../development/python-modules/pydeprecate { };
+
   pyfireservicerota = callPackage ../development/python-modules/pyfireservicerota { };
 
   pyflexit = callPackage ../development/python-modules/pyflexit { };
@@ -10199,6 +10201,8 @@ in {
 
   torchgpipe = callPackage ../development/python-modules/torchgpipe { };
 
+  torchmetrics = callPackage ../development/python-modules/torchmetrics { };
+
   torchinfo = callPackage ../development/python-modules/torchinfo { };
 
   torchvision = callPackage ../development/python-modules/torchvision { };
