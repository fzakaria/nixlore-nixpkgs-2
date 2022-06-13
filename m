From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.pyqt6-webengine: init at 6.3.1
Date: Mon, 13 Jun 2022 14:53:44 +0000
Message-ID: <177530.patch.ea0e64b11c45@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530/commits/ea0e64b11c45e26bafa0feada5b0339a6f2f0040
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqtwebengine/6.nix        | 85 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqtwebengine/6.nix

diff --git a/pkgs/development/python-modules/pyqtwebengine/6.nix b/pkgs/development/python-modules/pyqtwebengine/6.nix
new file mode 100644
index 000000000000..e56e881e58bf
--- /dev/null
+++ b/pkgs/development/python-modules/pyqtwebengine/6.nix
@@ -0,0 +1,85 @@
+{ lib
+, pythonPackages
+, pkg-config
+, cmake
+, qtbase
+, qtwayland
+, qtwebengine
+, wrapQtAppsHook
+}:
+
+# based on pkgs/development/python-modules/pyqt/6.nix
+
+with pythonPackages;
+
+buildPythonPackage rec {
+  pname = "PyQt6-WebEngine";
+  # TODO assert version == qtbase.version
+  version = "6.3.1";
+  format = "pyproject";
+
+  disabled = isPy27;
+
+  src = fetchPypi {
+    pname = "PyQt6_WebEngine";
+    inherit version;
+    sha256 = "sha256-w9H1UntLFfRBAtYXxZsddNmvUPghYp6TNfE99H3o8Ac=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '[tool.sip.project]' $'[tool.sip.project]\nsip-include-dirs = ["${pyqt6}/${python.sitePackages}/PyQt6/bindings"]'
+  '';
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    qmake2cmake
+    cmake
+    sip-pyqt6
+    qtbase
+    qtwebengine
+    pyqt6-builder
+  ];
+
+  buildInputs = [
+    sip-pyqt6
+    qtbase
+    qtwayland
+    qtwebengine
+  ];
+
+  propagatedBuildInputs = [ pyqt6 ];
+
+  dontWrapQtApps = true;
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "PyQt6.QtWebEngineCore"
+    "PyQt6.QtWebEngineQuick"
+    "PyQt6.QtWebEngineWidgets"
+  ];
+
+  enableParallelBuilding = true;
+
+  dontConfigure = true;
+
+  # help sip-pyqt6 to import /build/PyQt6-6.3.0/project.py
+  preBuild = ''
+    export PYTHONPATH="$PWD:$PYTHONPATH"
+  '';
+
+  passthru = {
+    inherit wrapQtAppsHook;
+  };
+
+  meta = with lib; {
+    description = "Python bindings for Qt6 WebEngine";
+    homepage    = "https://riverbankcomputing.com/";
+    license     = licenses.gpl3;
+    platforms   = lib.lists.intersectLists qtwebengine.meta.platforms platforms.mesaPlatforms;
+    maintainers = with maintainers; [ nrdxp milahu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 514c68e37c34..25c45d7b2743 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7953,6 +7953,10 @@ in {
     pythonPackages = self;
   };
 
+  pyqt6-webengine = pkgs.qt6Packages.callPackage ../development/python-modules/pyqtwebengine/6.nix {
+    pythonPackages = self;
+  };
+
   pyquery = callPackage ../development/python-modules/pyquery { };
 
   pyquaternion = callPackage ../development/python-modules/pyquaternion { };
