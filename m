From: "Marco A L Barbosa" <malbarbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] init: pyqtchart at 5.15.3
Date: Thu, 09 Jun 2022 13:36:44 +0000
Message-ID: <177034.patch.420340fa95d0@nixpkgs.nixlore.dev>
In-Reply-To: <177034@nixpkgs.nixlore.dev>
References: <177034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177034/commits/420340fa95d00d57a8b1e5631ec8d93c057fe8fa
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqtchart/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqtchart/default.nix

diff --git a/pkgs/development/python-modules/pyqtchart/default.nix b/pkgs/development/python-modules/pyqtchart/default.nix
new file mode 100644
index 000000000000..9139d81ced3e
--- /dev/null
+++ b/pkgs/development/python-modules/pyqtchart/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, pythonPackages
+, qtcharts
+, qtbase
+, qmake
+, pkg-config
+}:
+
+
+let
+  inherit (pythonPackages) buildPythonPackage fetchPypi python sip pqtcharts pyqt5 pyqt-builder;
+in buildPythonPackage rec {
+  pname = "PyQtChart";
+  version = qtcharts.version;
+  src = fetchPypi {
+    inherit version;
+    inherit pname;
+    sha256 = "1kxwhkp4mwrhdcfbcqimrhqhiglzsrr2c6mfqr60vralk9ld0m2z";
+  };
+  format = "pyproject";
+
+  nativeBuildInputs = [ sip pkg-config qmake qtcharts pyqt-builder ];
+  propagatedBuildInputs = [ pyqt5 ];
+
+  dontWrapQtApps = true;
+  dontConfigure = true;
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "[tool.sip.project]" "[tool.sip.project]''\nsip-include-dirs = [\"${pyqt5}/${python.sitePackages}/PyQt5/bindings\"]" \
+      --replace "\"PyQtChart-Qt (>=5.15)\"," ""
+  '';
+
+  postInstall = ''
+    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
+  '';
+
+  pythonImportsCheck = [ "PyQt5.QtChart" ];
+
+  meta = with lib; {
+    description = "PyQtChart is a set of Python bindings for The Qt Company’s Qt Charts library. The bindings sit on top of PyQt5 and are implemented as a single module";
+    homepage = "https://www.riverbankcomputing.com/software/pyqtchart/";
+    license = with licenses; [ lgpl3 ];
+    maintainers = with maintainers; [ malbarbo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d028ee32695c..fc839f00b82c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6594,6 +6594,10 @@ in {
 
   pypoolstation = callPackage ../development/python-modules/pypoolstation { };
 
+  pyqtchart = pkgs.libsForQt5.callPackage ../development/python-modules/pyqtchart {
+    pythonPackages = self;
+  };
+
   pyrevolve = callPackage ../development/python-modules/pyrevolve { };
 
   pyrfxtrx = callPackage ../development/python-modules/pyrfxtrx { };
