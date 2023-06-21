From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nitrokey-app2: init at 2.0.1
Date: Wed, 21 Jun 2023 21:00:41 +0000
Message-ID: <239052.patch.db1c2446f84f@nixpkgs.nixlore.dev>
In-Reply-To: <239052@nixpkgs.nixlore.dev>
References: <239052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239052/commits/db1c2446f84ff525703a92ef3cd206c4d4a565e6
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nitrokey-app2/default.nix | 96 +++++++++++++++++++
 .../security/nitrokey-app2/pyqt5-stubs.nix    | 60 ++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 158 insertions(+)
 create mode 100644 pkgs/tools/security/nitrokey-app2/default.nix
 create mode 100644 pkgs/tools/security/nitrokey-app2/pyqt5-stubs.nix

diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
new file mode 100644
index 000000000000..0c5602498637
--- /dev/null
+++ b/pkgs/tools/security/nitrokey-app2/default.nix
@@ -0,0 +1,96 @@
+{ lib
+, fetchFromGitHub
+, fetchpatch
+, wrapQtAppsHook
+, python3
+, pynitrokey
+}:
+
+let
+  python' = python3.override {
+    self = python';
+    packageOverrides = final: prev: {
+      pyqt5 = prev.pyqt5.override {
+        withConnectivity = true;
+        withMultimedia = true;
+        withLocation = true;
+        withSerialPort = true;
+        withTools = true;
+      };
+
+      pyqt5-stubs = final.callPackage ./pyqt5-stubs.nix { };
+    };
+  };
+
+  inherit (python'.pkgs) buildPythonApplication pythonOlder pyudev pyqt5-stubs;
+in
+
+buildPythonApplication rec {
+  pname = "nitrokey-app2";
+  version = "2.0.1";
+  format = "flit";
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "Nitrokey";
+    repo = "nitrokey-app2";
+    rev = "v${version}";
+    hash = "sha256-RCHXFlZUtBycCO+1nMAqRJliFZcbCqCo7HFmKagYa7U=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Nitrokey/nitrokey-app2/commit/3c20cf98216ed77ff9014d983fe2a242fbbeee07.patch";
+      name = "fix-entry-point.patch";
+      hash = "sha256-yP2Bjf4cOFukT/ImkW33xMiE89w4KlO0CCLdTiQ7Pus=";
+    })
+    (fetchpatch {
+      url = "https://github.com/Nitrokey/nitrokey-app2/commit/8b980ef1f556919c6d94265d896c7dbdd7f8fd79.patch";
+      name = "add-name-check-to-main.patch";
+      hash = "sha256-Zxn2CUkKrk0P+4a9kWEikqBwU8OpreHWqqhyH8jv8L0=";
+    })
+  ];
+
+  postPatch = ''
+    # upstream pins the exact version :-(
+    substituteInPlace pyproject.toml \
+      --replace 'pynitrokey ==0.4.35' 'pynitrokey >=0.4.35'
+  '';
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    # for running pyrcc5 and pyuic5
+    pyqt5-stubs
+  ];
+
+  propagatedBuildInputs = [
+    pyudev
+    pyqt5-stubs
+    pynitrokey
+  ];
+
+  # the pyproject.toml file seems to be incomplete and does not generate
+  # resources (i.e. run pyrcc5 and pyuic5) but the Makefile can do it
+  preBuild = ''
+    make build-ui
+  '';
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    wrapQtApp "$out/bin/nitrokeyapp"
+  '';
+
+  pythonImportsCheck = [
+    "nitrokeyapp"
+  ];
+
+  meta = with lib; {
+    description = "Graphical application to manage Nitrokey devices";
+    homepage = "https://github.com/Nitrokey/nitrokey-app2";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ panicgh ];
+    mainProgram = "nitrokeyapp";
+  };
+}
diff --git a/pkgs/tools/security/nitrokey-app2/pyqt5-stubs.nix b/pkgs/tools/security/nitrokey-app2/pyqt5-stubs.nix
new file mode 100644
index 000000000000..644dcfb71e40
--- /dev/null
+++ b/pkgs/tools/security/nitrokey-app2/pyqt5-stubs.nix
@@ -0,0 +1,60 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pyqt5
+, pyqtwebengine
+, pyqtchart
+, pyqt3d
+, pyqtdatavisualization
+, pytestCheckHook
+, pytest-xvfb
+}:
+
+buildPythonPackage rec {
+  pname = "pyqt5-stubs";
+  version = "5.15.6.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "python-qt-tools";
+    repo = "PyQt5-stubs";
+    rev = version;
+    hash = "sha256-qWnvlHnFRy8wbZJ28C0pYqAxod623Epe5z5FZufheDc=";
+  };
+
+  postPatch = ''
+    # pulls in a dependency to mypy, but we don't want to run linters
+    rm tests/test_stubs.py
+    '';
+
+  propagatedBuildInputs = [
+    pyqt5
+    pyqtwebengine
+    pyqtchart
+    pyqt3d
+    pyqtdatavisualization
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xvfb
+  ];
+
+  disabledTests = [
+    "test_files"
+  ];
+
+  pythonImportsCheck = [
+    "PyQt5-stubs"
+  ];
+
+  meta = with lib; {
+    description = "PEP561 stub files for the PyQt5 framework";
+    homepage = "https://github.com/python-qt-tools/PyQt5-stubs";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ panicgh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1475bea3971e..bf1940667522 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40599,6 +40599,8 @@ with pkgs;
 
   nitrokey-app = libsForQt5.callPackage ../tools/security/nitrokey-app { };
 
+  nitrokey-app2 = libsForQt5.callPackage ../tools/security/nitrokey-app2 { };
+
   fpm2 = callPackage ../tools/security/fpm2 { };
 
   simplenote = callPackage ../applications/misc/simplenote { };
