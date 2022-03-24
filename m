From: "Chris Hammill" <cfhammill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add albumentations, qudida, grad-cam, and ttach
Date: Thu, 24 Mar 2022 23:48:04 +0000
Message-ID: <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
In-Reply-To: <165715@nixpkgs.nixlore.dev>
References: <165715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165715/commits/0a59b1591ec8d2f519cf10424149e1a7e16091f5
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/albumentations/default.nix | 46 +++++++++++++++++++
 .../python-modules/grad-cam/default.nix       | 43 +++++++++++++++++
 .../python-modules/qudida/default.nix         | 43 +++++++++++++++++
 .../python-modules/ttach/default.nix          | 25 ++++++++++
 pkgs/top-level/python-packages.nix            |  8 ++++
 5 files changed, 165 insertions(+)
 create mode 100644 pkgs/development/python-modules/albumentations/default.nix
 create mode 100644 pkgs/development/python-modules/grad-cam/default.nix
 create mode 100644 pkgs/development/python-modules/qudida/default.nix
 create mode 100644 pkgs/development/python-modules/ttach/default.nix

diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
new file mode 100644
index 000000000000..9305bc242098
--- /dev/null
+++ b/pkgs/development/python-modules/albumentations/default.nix
@@ -0,0 +1,46 @@
+{ fetchPypi
+, buildPythonPackage
+, lib
+, numpy
+, scipy
+, scikitimage
+, pyyaml
+, qudida
+, pytorch
+, torchvision
+, imgaug
+, pytest
+, opencv3
+}:
+
+buildPythonPackage rec {
+  pname = "albumentations";
+  version = "1.1.0";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "YLBnswk5CLzFKtsqpdRPV+vbuKtXpHsLQvPcHTsc6CQ=";
+  };
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    scikitimage
+    pyyaml
+    qudida
+  ];
+
+  checkInputs = [ pytest pytorch torchvision imgaug opencv3 ];
+  ## the subsitute stops it from fishing for a source of opencv which we provide with opencv3
+  postPatch = ''
+    substituteInPlace setup.py --replace \
+        "install_requires=get_install_requirements(INSTALL_REQUIRES, CHOOSE_INSTALL_REQUIRES)" \
+        "install_requires=INSTALL_REQUIRES"
+  '';
+  pythonImportsCheck = [ "albumentations" ];
+
+  meta = with lib; {
+    description = "Python library for image augmentation";
+    homepage = "https://github.com/albumentations-team/albumentations";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ cfhammill ];
+  };
+}
diff --git a/pkgs/development/python-modules/grad-cam/default.nix b/pkgs/development/python-modules/grad-cam/default.nix
new file mode 100644
index 000000000000..b5e6856b39f6
--- /dev/null
+++ b/pkgs/development/python-modules/grad-cam/default.nix
@@ -0,0 +1,43 @@
+{ fetchPypi
+, buildPythonPackage
+, lib
+, numpy
+, pillow
+, pytorch
+, torchvision
+, ttach
+, tqdm
+, opencv3
+}:
+
+buildPythonPackage rec {
+  pname = "grad-cam";
+  version = "1.3.7";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "y9LlgmgbP7X+Qdx+cs0Z4b1mXgPhgCX1IFCvLTI8ces=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pillow
+    pytorch
+    torchvision
+    ttach
+    tqdm
+    opencv3
+  ];
+  ## opencv-python is how grad-cam prefers to get opencv, we use opencv3 instead above
+  postPatch = ''
+    substituteInPlace requirements.txt --replace "opencv-python" ""
+  '';
+
+  pythonImportsCheck = [ "pytorch_grad_cam" ];
+
+  meta = with lib; {
+    description = "Class Activation Map methods implemented in Pytorch";
+    homepage = "https://github.com/jacobgil/pytorch-grad-cam";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ cfhammill ];
+  };
+}
diff --git a/pkgs/development/python-modules/qudida/default.nix b/pkgs/development/python-modules/qudida/default.nix
new file mode 100644
index 000000000000..2cf5563c5608
--- /dev/null
+++ b/pkgs/development/python-modules/qudida/default.nix
@@ -0,0 +1,43 @@
+{ fetchPypi
+, buildPythonPackage
+, lib
+, numpy
+, scikit-learn
+, typing-extensions
+, opencv3
+}:
+
+buildPythonPackage rec {
+  pname = "qudida";
+  version = "0.0.4";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2xmOKIerDJqgAj5WWvv/Qd+3azYfhf1eE/eA11uhjMg=";
+  };
+  propagatedBuildInputs = [
+    numpy
+    scikit-learn
+    typing-extensions
+    opencv3
+  ];
+  pythonImportsCheck = [ "qudida" ];
+
+  ## This post patch creates a requirements.txt which is used by setup.py if it exists
+  ## otherwise it gets the same dependencies plus opencv-python hardcoded
+  ## the subsitute stops it from fishing for a source of opencv which we provide with opencv3
+  postPatch = ''
+    echo "numpy>=0.18.0" > requirements.txt
+    echo "scikit-learn>=0.19.1" >> requirements.txt
+    echo "typing-extensions" >> requirements.txt
+    substituteInPlace setup.py --replace \
+        "install_requires=get_install_requirements(INSTALL_REQUIRES, CHOOSE_INSTALL_REQUIRES)" \
+        "install_requires=INSTALL_REQUIRES"
+  '';
+
+  meta = with lib; {
+    description = "QuDiDA (QUick and DIrty Domain Adaptation)";
+    homepage = "https://github.com/arsenyinfo/qudida";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ cfhammill ];
+  };
+}
diff --git a/pkgs/development/python-modules/ttach/default.nix b/pkgs/development/python-modules/ttach/default.nix
new file mode 100644
index 000000000000..558886caecd3
--- /dev/null
+++ b/pkgs/development/python-modules/ttach/default.nix
@@ -0,0 +1,25 @@
+{ fetchPypi
+, pytest
+, pytorch
+, buildPythonPackage
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "ttach";
+  version = "0.0.3";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "EgxN2IH+sOnI3WOxVPJlWJHD4gaJtoqU0WK/1VV7y0g=";
+  };
+  checkInputs = [ pytest pytorch ];
+  pythonImportsCheck = [ "ttach" ];
+
+  meta = with lib; {
+    description = "Image Test Time Augmentation with PyTorch!";
+    homepage = "https://github.com/qubvel/ttach";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ cfhammill ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f4a3a9fba58..71f02d1e1ab1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -450,6 +450,8 @@ in {
 
   alarmdecoder = callPackage ../development/python-modules/alarmdecoder { };
 
+  albumentations = callPackage ../development/python-modules/albumentations { };
+
   alectryon = callPackage ../development/python-modules/alectryon { };
 
   alembic = callPackage ../development/python-modules/alembic { };
@@ -3523,6 +3525,8 @@ in {
 
   gql = callPackage ../development/python-modules/gql { };
 
+  grad-cam = callPackage ../development/python-modules/grad-cam { };
+
   gradient = callPackage ../development/python-modules/gradient { };
 
   gradient-utils = callPackage ../development/python-modules/gradient-utils { };
@@ -8567,6 +8571,8 @@ in {
 
   quantum-gateway = callPackage ../development/python-modules/quantum-gateway { };
 
+  qudida = callPackage ../development/python-modules/qudida { };
+
   querystring_parser = callPackage ../development/python-modules/querystring-parser { };
 
   questionary = callPackage ../development/python-modules/questionary { };
@@ -10123,6 +10129,8 @@ in {
 
   trytond = callPackage ../development/python-modules/trytond { };
 
+  ttach = callPackage ../development/python-modules/ttach { };
+
   ttls = callPackage ../development/python-modules/ttls { };
 
   ttp = callPackage ../development/python-modules/ttp { };
