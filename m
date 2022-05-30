From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyqt6.pyqtwebengine: init
Date: Mon, 30 May 2022 19:16:01 +0000
Message-ID: <175510.patch.be3e2c7f7713@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510/commits/be3e2c7f7713642ebbf7f71a20deef08ac63bb4d
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix  |  5 ++
 .../python-modules/pyqtwebengine/6.x.nix      | 71 +++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqtwebengine/6.x.nix

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index 300794331c6c..9044da4ddd4a 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , python
+, pythonPackages
 , isPy27
 , fetchPypi
 , pkg-config
@@ -97,6 +98,10 @@ in buildPythonPackage rec {
     inherit sip pyqt6_sip;
     multimediaEnabled = withMultimedia;
     WebSocketsEnabled = withWebSockets;
+
+    pyqtwebengine = qt6Packages.callPackage ../pyqtwebengine/6.x.nix {
+      inherit pythonPackages qt6Libs;
+    };
   };
 
   configurePhase = ''
diff --git a/pkgs/development/python-modules/pyqtwebengine/6.x.nix b/pkgs/development/python-modules/pyqtwebengine/6.x.nix
new file mode 100644
index 000000000000..334790417156
--- /dev/null
+++ b/pkgs/development/python-modules/pyqtwebengine/6.x.nix
@@ -0,0 +1,71 @@
+{ lib, pythonPackages, pkg-config
+, qtbase, qtsvg, qtwebengine, python
+, wrapQtAppsHook, qt6Libs, qtpositioning
+}:
+
+let
+  inherit (pythonPackages) buildPythonPackage python isPy27 pyqt6 enum34 sip pyqt-builder;
+  qt6Libs' = qt6Libs.overrideAttrs (o:
+    {paths = o.paths ++ lib.flatten (map (x: [x.dev x.out])[
+      qtwebengine
+      qtpositioning
+    ]);}
+  );
+in buildPythonPackage rec {
+  pname = "PyQt6_WebEngine";
+  version = "6.3.1";
+  format = "pyproject";
+
+  disabled = isPy27;
+
+  src = pythonPackages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-w9H1UntLFfRBAtYXxZsddNmvUPghYp6TNfE99H3o8Ac=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "[tool.sip.project]" "[tool.sip.project]''\nsip-include-dirs = [\"${pyqt6}/${python.sitePackages}/PyQt6/bindings\"]"
+  '';
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    sip
+    qt6Libs'
+    qtwebengine
+    pyqt-builder
+  ];
+
+  buildInputs = [
+    sip
+    qt6Libs'
+    qtwebengine
+  ];
+
+  propagatedBuildInputs = [ pyqt6 ];
+
+  dontWrapQtApps = true;
+
+  # Checked using pythonImportsCheck
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "PyQt6.QtWebEngineCore"
+    "PyQt6.QtWebEngineWidgets"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    inherit wrapQtAppsHook;
+  };
+
+  meta = with lib; {
+    description = "Python bindings for Qt6";
+    homepage    = "http://www.riverbankcomputing.co.uk";
+    license     = licenses.gpl3;
+    platforms   = lib.lists.intersectLists qtwebengine.meta.platforms platforms.mesaPlatforms;
+  };
+}
