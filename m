From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Wed, 22 Jun 2022 08:28:03 +0000
Message-ID: <177530.c1162806582@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1162806582
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[PyQt6-WebEngine](https://pypi.org/project/PyQt6-WebEngine/) requires qt 6.3.1 &rarr; #178171

DRAFT-python3Packages.pyqt6-webengine.patch
```diff
From 6f6d1f2ee9e7697801069d2f38289650dd257a51 Mon Sep 17 00:00:00 2001
From: Milan Hauth <milahu@gmail.com>
Date: Wed, 22 Jun 2022 10:31:32 +0200
Subject: [PATCH] DRAFT python3Packages.pyqt6-webengine

---
 .../python-modules/pyqtwebengine/6.x.nix      | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqtwebengine/6.x.nix

diff --git a/pkgs/development/python-modules/pyqtwebengine/6.x.nix b/pkgs/development/python-modules/pyqtwebengine/6.x.nix
new file mode 100644
index 00000000000..7363b882f4d
--- /dev/null
+++ b/pkgs/development/python-modules/pyqtwebengine/6.x.nix
@@ -0,0 +1,88 @@
+# based on pkgs/development/python-modules/pyqt/6.x.nix
+
+{ lib
+, pythonPackages
+, pkg-config
+, cmake
+, qtbase
+, qtsvg
+, qtwebengine
+, wrapQtAppsHook
+}:
+
+let
+  inherit (pythonPackages) buildPythonPackage python isPy27 pyqt6 enum34 sip pyqt-builder qmake2cmake;
+in buildPythonPackage rec {
+  pname = "PyQt6-WebEngine";
+  version = "6.3.1";
+  format = "pyproject";
+
+  disabled = isPy27;
+
+  src = pythonPackages.fetchPypi {
+    pname = "PyQt6_WebEngine";
+    inherit version;
+    sha256 = "sha256-w9H1UntLFfRBAtYXxZsddNmvUPghYp6TNfE99H3o8Ac=";
+  };
+
+  postPatch = ''
+
+    # TODO ...
+    cat pyproject.toml
+    exit 1
+
+    substituteInPlace pyproject.toml \
+      --replace "[tool.sip.project]" "[tool.sip.project]''\nsip-include-dirs = [\"${pyqt6}/${python.sitePackages}/pyqt6/bindings\"]"
+  '';
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    qmake2cmake
+    cmake
+    sip
+    qtbase
+    qtsvg
+    qtwebengine
+    pyqt-builder
+  ];
+
+  buildInputs = [
+    sip
+    qtbase
+    qtsvg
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
+    "PyQt6.QtWebEngine"
+    "PyQt6.QtWebEngineWidgets"
+  ];
+
+  # help sip to import /build/PyQt6-6.3.0/project.py
+  # to enable parallel configure + codegen
+  enableParallelBuilding = true;
+  configurePhase = ''
+    export PYTHONPATH="$PWD:$PYTHONPATH"
+  '';
+
+  passthru = {
+    inherit wrapQtAppsHook;
+  };
+
+  meta = with lib; {
+    description = "Python bindings for Qt6 WebEngine";
+    homepage    = "http://www.riverbankcomputing.co.uk";
+    license     = licenses.gpl3;
+    platforms   = lib.lists.intersectLists qtwebengine.meta.platforms platforms.mesaPlatforms;
+    maintainers = with maintainers; [ nrdxp milahu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d12435b5d42..03c5ed1d397 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7855,6 +7855,10 @@ in {
     pythonPackages = self;
   };
 
+  pyqt6-webengine = pkgs.qt6Packages.callPackage ../development/python-modules/pyqtwebengine/6.x.nix {
+    pythonPackages = self;
+  };
+
   pyquery = callPackage ../development/python-modules/pyquery { };
 
   pyquaternion = callPackage ../development/python-modules/pyquaternion { };
-- 
2.36.1


```
