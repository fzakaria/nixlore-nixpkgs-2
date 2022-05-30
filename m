From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pyqt6: init
Date: Mon, 30 May 2022 19:16:00 +0000
Message-ID: <175510.patch.cd153e484700@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510/commits/cd153e4847003f625535910fc196e94b0514a342
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix  | 158 ++++++++++++++++++
 .../pyqt/pyqt6-fix-find-dbus-python.patch     |  26 +++
 pkgs/development/python-modules/pyqt/sip6.nix |  28 ++++
 pkgs/top-level/python-packages.nix            |   4 +
 4 files changed, 216 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqt/6.x.nix
 create mode 100644 pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch
 create mode 100644 pkgs/development/python-modules/pyqt/sip6.nix

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
new file mode 100644
index 000000000000..300794331c6c
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -0,0 +1,158 @@
+{ lib
+, buildPythonPackage
+, python
+, isPy27
+, fetchPypi
+, pkg-config
+, dbus
+, lndir
+, dbus-python
+, sip
+, pyqt6_sip
+, pyqt-builder
+, qt6Packages
+, symlinkJoin
+, makeWrapper
+, withConnectivity ? false
+, withMultimedia ? false
+, withWebSockets ? false
+, withLocation ? false
+}:
+let
+  # FIXME: qmake no longer supports splitting outputs into various paths
+  # It also doesn't like symlinks, so the only option for now is to simply
+  # copy all dependencies under a single directory.
+  qt6Libs = with qt6Packages;
+    (symlinkJoin {
+      name = "qt6-libs";
+      paths = lib.flatten (map (x: [x.out x.dev]) [
+        qtbase
+        qtdeclarative
+        qtsvg
+        qtwebchannel
+      ]
+        ++ lib.optional withConnectivity qtconnectivity
+        ++ lib.optional withMultimedia qtmultimedia
+        ++ lib.optional withWebSockets qtwebsockets
+        ++ lib.optional withLocation qtpositioning
+    );})
+    .overrideAttrs (o: {
+      buildCommand = builtins.concatStringsSep "\n" [
+        o.buildCommand
+        ''
+         ( TMPLINKS=$(mktemp -u)
+            trap "rm -rf $TMPLINKS" EXIT
+
+            mv $out $TMPLINKS
+
+            cp --reflink=auto -rL $TMPLINKS $out
+         )
+        ''
+      ];
+    });
+
+    out = placeholder "out";
+
+in buildPythonPackage rec {
+  pname = "PyQt6";
+  version = "6.3.1";
+  format = "pyproject";
+
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-jMbiHbr3BH0fyJfjlszZcQoS8u+XZWPa1l8GAX0sl1c=";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = with qt6Packages; [
+    pkg-config
+    lndir
+    sip
+    qt6Libs
+    makeWrapper
+  ];
+
+  buildInputs = with qt6Packages; [
+    dbus
+    qt6Libs
+    pyqt-builder
+  ];
+
+  propagatedBuildInputs = [
+    dbus-python
+    pyqt6_sip
+  ];
+
+  patches = [
+    # TODO: contribute upstream
+    ./pyqt6-fix-find-dbus-python.patch
+  ];
+
+  passthru = {
+    inherit sip pyqt6_sip;
+    multimediaEnabled = withMultimedia;
+    WebSocketsEnabled = withWebSockets;
+  };
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export PYTHONPATH=$PYTHONPATH:${out}/lib/${python.libPrefix}/site-packages
+
+    sip-build --no-make \
+     --confirm-license \
+     --build-dir=dist \
+     --target-dir=${out}/lib/${python.libPrefix}/site-packages \
+     --scripts-dir=${out}/bin \
+     --no-qml-plugin
+
+    runHook postConfigure
+  '';
+
+  # Checked using pythonImportsCheck
+  doCheck = false;
+
+  buildPhase = ''
+    cd dist
+    make -j "$NIX_BUILD_CORES"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    make install -j "$NIX_BUILD_CORES"
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    for i in ${out}/bin/*; do
+      wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"
+    done
+  '';
+
+  pythonImportsCheck = [
+    "PyQt6"
+    "PyQt6.QtCore"
+    "PyQt6.QtQml"
+    "PyQt6.QtWidgets"
+    "PyQt6.QtGui"
+  ]
+    ++ lib.optional withWebSockets "PyQt6.QtWebSockets"
+    ++ lib.optional withMultimedia "PyQt6.QtMultimedia"
+    ++ lib.optional withConnectivity "PyQt6.QtConnectivity"
+    ++ lib.optional withLocation "PyQt6.QtPositioning";
+
+  meta = with lib; {
+    description = "Python bindings for Qt6";
+    homepage    = "https://riverbankcomputing.com/";
+    license     = licenses.gpl3Only;
+    platforms   = platforms.mesaPlatforms;
+    maintainers = with maintainers; [ nrdxp ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch b/pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch
new file mode 100644
index 000000000000..107a9746ae2f
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch
@@ -0,0 +1,26 @@
+From 67e4baafcb63bb016044bd8304db0bf9afdff40a Mon Sep 17 00:00:00 2001
+From: Timothy DeHerrera <tim@nrdxp.dev>
+Date: Thu, 2 Jun 2022 19:03:51 -0600
+Subject: [PATCH] [PATCH] Fix building with Nix
+
+Find dbus-python with pkg-config
+---
+ project.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/project.py b/project.py
+index 71800c4..c4875c1 100644
+--- a/project.py
++++ b/project.py
+@@ -248,7 +248,7 @@ del find_qt
+         dbus_lib_dirs = []
+         dbus_libs = []
+ 
+-        args = ['pkg-config', '--cflags-only-I', '--libs dbus-1']
++        args = ['pkg-config', '--cflags-only-I', '--libs', 'dbus-1', 'dbus-python']
+ 
+         for line in self.read_command_pipe(args, fatal=False):
+             for flag in line.strip().split():
+-- 
+2.36.0
+
diff --git a/pkgs/development/python-modules/pyqt/sip6.nix b/pkgs/development/python-modules/pyqt/sip6.nix
new file mode 100644
index 000000000000..205f9b7928cc
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt/sip6.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pyqt6-sip";
+  version = "13.4.0";
+
+  src = fetchPypi {
+    pname = "PyQt6_sip";
+    inherit version;
+    sha256 = "sha256-bYej7lhy11EbdpV9aKMhCTUsrzt6QqAdnuIAMrNQ2Xk=";
+  };
+
+  # There is no test code and the check phase fails with:
+  # > error: could not create 'PyQt6/sip.cpython-39-x86_64-linux-gnu.so': No such file or directory
+  doCheck = false;
+  pythonImportsCheck = ["PyQt6.sip"];
+
+  meta = with lib; {
+    description = "Python bindings for Qt6";
+    homepage    = "https://www.riverbankcomputing.com/software/sip/";
+    license     = licenses.gpl3Only;
+    platforms   = platforms.mesaPlatforms;
+    maintainers = with maintainers; [ nrdxp ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e59b83b981f3..2de4f530c147 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8119,8 +8119,12 @@ in {
 
   pyqt5 = callPackage ../development/python-modules/pyqt/5.x.nix { };
 
+  pyqt6 = callPackage ../development/python-modules/pyqt/6.x.nix { };
+
   pyqt5_sip = callPackage ../development/python-modules/pyqt/sip.nix { };
 
+  pyqt6_sip = callPackage ../development/python-modules/pyqt/sip6.nix { };
+
   pyqt5_with_qtmultimedia = self.pyqt5.override {
     withMultimedia = true;
   };
