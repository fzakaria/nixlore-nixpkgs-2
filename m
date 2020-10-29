From: "Nicolai Kellerer" <nicolai@kellerer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pyqtgraph: use PyQt5 and enable tests
Date: Thu, 29 Oct 2020 21:05:53 +0000
Message-ID: <102100.patch.f0087e297e9a@nixpkgs.nixlore.dev>
In-Reply-To: <102100@nixpkgs.nixlore.dev>
References: <102100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102100/commits/f0087e297e9aa83ff46ed258a35f488a8b8f2332
X-GitHub-Login: nbke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqtgraph/default.nix      | 41 +++++++++++++++----
 1 file changed, 33 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
index d1850c1288d6..a86fcb59f09a 100644
--- a/pkgs/development/python-modules/pyqtgraph/default.nix
+++ b/pkgs/development/python-modules/pyqtgraph/default.nix
@@ -1,24 +1,49 @@
 { stdenv
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , scipy
 , numpy
-, pyqt4
+, pyqt5
 , pyopengl
+, h5py
+, qt5
+, python
+, pytest
+, freefont_ttf
+, makeFontsConf
 }:
 
-buildPythonPackage rec {
+let
+  fontsConf = makeFontsConf {
+    fontDirectories = [ freefont_ttf ];
+  };
+in buildPythonPackage rec {
   pname = "pyqtgraph";
   version = "0.11.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0p5k73wjfh0zzjvby8b5107cx7x0c2rdj66zh1nc8y95i0anf2na";
+  src = fetchFromGitHub {
+    owner = "pyqtgraph";
+    repo = "pyqtgraph";
+    rev = "pyqtgraph-${version}";
+    sha256 = "03fvpkqdn80ni51msvyivmghw41qk4vplwdqndkvzzzlppimdjbn";
   };
 
-  propagatedBuildInputs = [ scipy numpy pyqt4 pyopengl ];
+  propagatedBuildInputs = [ numpy pyqt5 scipy pyopengl h5py ];
+
+  checkInputs = [ pytest ];
+
+  checkPhase = ''
+    export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
+    export QT_QPA_PLATFORM=offscreen
+
+    export FONTCONFIG_FILE=${fontsConf}
 
-  doCheck = false;  # "PyQtGraph requires either PyQt4 or PySide; neither package could be imported."
+    # disable 6 tests which try to clone https://github.com/pyqtgraph/test-data
+    ${python.interpreter} test.py --pyqt5 \
+      -k "not test_ImageItem and not test_ImageItem_axisorder \
+      and not test_PlotCurveItem and not test_getArrayRegion \
+      and not test_getArrayRegion_axisorder and not test_PolyLineROI"
+  '';
 
   meta = with stdenv.lib; {
     description = "Scientific Graphics and GUI Library for Python";
