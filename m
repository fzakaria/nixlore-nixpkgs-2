From: "Chris Hammill" <cfhammill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.niwidgets: init at 0.2.2
Date: Tue, 12 Apr 2022 23:54:14 +0000
Message-ID: <168423.patch.b83bb6dc7e85@nixpkgs.nixlore.dev>
In-Reply-To: <168423@nixpkgs.nixlore.dev>
References: <168423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168423/commits/b83bb6dc7e85f4de9d7d03c050f10c98d403d5c3
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

further adds 3 dependencies

python3Packages.pythreejs: init at 2.3.0
python3Packages.ipyvolume: init at 0.5.2
python3Packages.ipywebrtc: init at 0.6.0
---
 .../python-modules/ipyvolume/default.nix      | 26 +++++++++++
 .../python-modules/ipywebrtc/default.nix      | 25 +++++++++++
 .../python-modules/niwidgets/default.nix      | 43 +++++++++++++++++++
 .../python-modules/pythreejs/default.nix      | 23 ++++++++++
 pkgs/top-level/python-packages.nix            |  8 ++++
 5 files changed, 125 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipyvolume/default.nix
 create mode 100644 pkgs/development/python-modules/ipywebrtc/default.nix
 create mode 100644 pkgs/development/python-modules/niwidgets/default.nix
 create mode 100644 pkgs/development/python-modules/pythreejs/default.nix

diff --git a/pkgs/development/python-modules/ipyvolume/default.nix b/pkgs/development/python-modules/ipyvolume/default.nix
new file mode 100644
index 000000000000..0a19742baeac
--- /dev/null
+++ b/pkgs/development/python-modules/ipyvolume/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, ipywidgets
+, pythreejs
+, ipywebrtc
+, pillow
+}:
+
+buildPythonPackage rec {
+  pname = "ipyvolume";
+  version = "0.5.2";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "Gcve6i2InNG7cPe4L4FIM60LPRFcgXHXt4YIUdj7vSY=";
+  };
+  propagatedBuildInputs = [ ipywidgets pythreejs ipywebrtc pillow ];
+  doCheck = false; # tries to do some headless browsing
+  pythonImportsCheck = [ "ipyvolume" ];
+  meta = {
+    description = "IPython widget for rendering 3d volumes and glyphs (e.g. scatter and quiver) in the Jupyter notebook";
+    homepage = "https://github.com/maartenbreddels/ipyvolume";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cfhammill ];
+  };
+}
diff --git a/pkgs/development/python-modules/ipywebrtc/default.nix b/pkgs/development/python-modules/ipywebrtc/default.nix
new file mode 100644
index 000000000000..682b07fc9c85
--- /dev/null
+++ b/pkgs/development/python-modules/ipywebrtc/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, jupyter-packaging
+, ipywidgets
+, ipython
+}:
+
+buildPythonPackage rec {
+  pname = "ipywebrtc";
+  version = "0.6.0";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "+Kw8wCs2M7WfOIrvZ5Yc/1f5ACj9MDuziGxjw9Yx2hM=";
+  };
+  propagatedBuildInputs = [ jupyter-packaging ];
+  checkInputs = [ ipython ipywidgets ];
+  pythonImportsCheck = [ "ipywebrtc" ];
+  meta = {
+    description = "WebRTC for Jupyter notebook/lab";
+    homepage = "https://github.com/maartenbreddels/ipywebrtc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cfhammill ];
+  };
+}
diff --git a/pkgs/development/python-modules/niwidgets/default.nix b/pkgs/development/python-modules/niwidgets/default.nix
new file mode 100644
index 000000000000..f38202df7e14
--- /dev/null
+++ b/pkgs/development/python-modules/niwidgets/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, nibabel
+, nilearn
+, ipywidgets
+, ipyvolume
+, matplotlib
+, numpy
+, scipy
+, scikit-learn
+}:
+
+buildPythonPackage rec {
+  pname = "niwidgets";
+  version = "0.2.2";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "Qq98crGNaNl4NcjAW1uFf8CzQTzUJ/26kSWzRsLSc2o=";
+  };
+  propagatedBuildInputs = [
+    nibabel
+    nilearn
+    ipywidgets
+    ipyvolume
+    matplotlib
+    numpy
+    scipy
+    scikit-learn
+  ];
+  postPatch = ''
+    substituteInPlace setup.py --replace "nilearn>=0.5.2,<0.6.0" "nilearn"
+    substituteInPlace setup.py --replace "scikit-learn>=0.20.3,<0.21.0" "scikit-learn"
+    substituteInPlace setup.py --replace "nibabel>=2.4,<3.0" "nibabel"
+  '';
+  pythonImportsCheck = [ "niwidgets" ];
+  meta = {
+    description = "Interactive jupyter widgets for neuroimaging.";
+    homepage = "https://github.com/nipy/niwidgets";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cfhammill ];
+  };
+}
diff --git a/pkgs/development/python-modules/pythreejs/default.nix b/pkgs/development/python-modules/pythreejs/default.nix
new file mode 100644
index 000000000000..ae4afb645dca
--- /dev/null
+++ b/pkgs/development/python-modules/pythreejs/default.nix
@@ -0,0 +1,23 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, ipywidgets
+, ipydatawidgets
+}:
+
+buildPythonPackage rec {
+  pname = "pythreejs";
+  version = "2.3.0";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "Ixt/ztJIX6CUXgHk3RH7uS1K73Q3al6+bnxADcxOPCU=";
+  };
+  propagatedBuildInputs = [ ipywidgets ipydatawidgets ];
+  pythonImportsCheck = [ "pythreejs" ];
+  meta = {
+    description = "Interactive 3D graphics for the Jupyter Notebook and JupyterLab, using Three.js and Jupyter Widgets.";
+    homepage = "https://github.com/jupyter-widgets/pythreejs";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ cfhammill ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5aaf35c45a45..319fd090a526 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4138,10 +4138,14 @@ in {
 
   ipython = callPackage ../development/python-modules/ipython { };
 
+  ipyvolume = callPackage ../development/python-modules/ipyvolume { };
+
   ipyvue = callPackage ../development/python-modules/ipyvue { };
 
   ipyvuetify = callPackage ../development/python-modules/ipyvuetify { };
 
+  ipywebrtc = callPackage ../development/python-modules/ipywebrtc { };
+
   ipywidgets = callPackage ../development/python-modules/ipywidgets { };
 
   irc = callPackage ../development/python-modules/irc { };
@@ -5562,6 +5566,8 @@ in {
 
   nitransforms = callPackage ../development/python-modules/nitransforms { };
 
+  niwidgets = callPackage ../development/python-modules/niwidgets { };
+
   nix-kernel = callPackage ../development/python-modules/nix-kernel {
     inherit (pkgs) nix;
   };
@@ -8353,6 +8359,8 @@ in {
     inherit (pkgs.llvmPackages) openmp;
   };
 
+  pythreejs = callPackage ../development/python-modules/pythreejs { };
+
   pyeapi = callPackage ../development/python-modules/pyeapi { };
 
   pyeverlights = callPackage ../development/python-modules/pyeverlights { };
