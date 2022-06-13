From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.pyqt6: init at 6.3.1
Date: Mon, 13 Jun 2022 14:53:43 +0000
Message-ID: <177530.patch.273021763906@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530/commits/273021763906b1d205d22b195624acbd5d4cb571
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.nix    | 160 ++++++++++++++++++
 .../pyqt/debug-dbus-abi-version-blah.patch    |  73 ++++++++
 .../pyqt/pyqt6-fix-find-dbus-python.patch     |  25 +++
 pkgs/development/python-modules/pyqt/sip6.nix |  28 +++
 pkgs/top-level/python-packages.nix            |   4 +
 5 files changed, 290 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqt/6.nix
 create mode 100644 pkgs/development/python-modules/pyqt/debug-dbus-abi-version-blah.patch
 create mode 100644 pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch
 create mode 100644 pkgs/development/python-modules/pyqt/sip6.nix

diff --git a/pkgs/development/python-modules/pyqt/6.nix b/pkgs/development/python-modules/pyqt/6.nix
new file mode 100644
index 000000000000..3745f02751d1
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt/6.nix
@@ -0,0 +1,160 @@
+# NOTE: updating pyqt6 usually requires updating:
+# * pyqt6-builder in pkgs/development/python-modules/pyqt-builder/6.nix
+# * sip-pyqt6 in pkgs/development/python-modules/sip/pyqt6.nix
+# * pyqt6_sip in pkgs/development/python-modules/pyqt/sip6.nix
+# * pyqt6-webengine in pkgs/development/python-modules/pyqtwebengine/6.nix
+
+{ lib
+, buildPythonPackage
+, isPy27
+, fetchPypi
+, pkg-config
+, dbus
+, lndir
+, dbus-python
+, sip-pyqt6
+, pyqt6_sip
+, pyqt6-builder
+, qmake2cmake
+, cmake
+, qt6Packages
+, python
+, withConnectivity ? true
+, withMultimedia ? true
+, withWebSockets ? true
+, withLocation ? true
+}:
+
+buildPythonPackage rec {
+  pname = "PyQt6";
+  # TODO assert version == qt6Packages.qtbase.version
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
+  # debug cmake
+  #cmakeFlags = [ "--debug-output" ];
+  #cmakeFlags = [ "--trace-expand" ];
+
+  # uncomment to debug qmake2cmake
+  #QMAKE2CMAKE_DEBUG = "1";
+  SIP_DEBUG = "1";
+  #PYQT_BUILDER_DEBUG = "1";
+  # uncomment to dump generated files to stdout
+  #QMAKE2CMAKE_DEBUG_DUMP_FILES = "1";
+  #PYQT_BUILDER_DEBUG_DUMP_MAKE_FILES = "1";
+  #SIP_DEBUG_DUMP_FILES = "1";
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = with qt6Packages; [
+    pkg-config
+    lndir
+    sip-pyqt6
+    qtbase
+    qmake2cmake
+    cmake
+    qtsvg
+    qtdeclarative
+    qtwebchannel
+  ]
+    ++ lib.optional withConnectivity qtconnectivity
+    ++ lib.optional withMultimedia qtmultimedia
+    ++ lib.optional withWebSockets qtwebsockets
+    ++ lib.optional withLocation qtpositioning;
+
+  buildInputs = with qt6Packages; [
+    dbus
+    qtbase
+    qtwayland
+    qtsvg
+    qtdeclarative
+    pyqt6-builder
+  ]
+    ++ lib.optional withConnectivity qtconnectivity
+    ++ lib.optional withWebSockets qtwebsockets
+    ++ lib.optional withLocation qtpositioning;
+
+  propagatedBuildInputs = [
+    dbus-python
+    pyqt6_sip
+  ];
+
+  patches = [
+    ./pyqt6-fix-find-dbus-python.patch
+
+    # TODO reduce patch to
+    # if tool in {'pep517', 'wheel'}:
+    ./debug-dbus-abi-version-blah.patch
+  ];
+
+  passthru = {
+    inherit sip-pyqt6 pyqt6_sip;
+    multimediaEnabled = withMultimedia;
+    WebSocketsEnabled = withWebSockets;
+  };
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
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "PyQt6"
+    "PyQt6.QtCore"
+    "PyQt6.QtNetwork"
+    "PyQt6.QtSql"
+    "PyQt6.QtSvg"
+    "PyQt6.QtXml"
+    "PyQt6.QtQml"
+    "PyQt6.QtQuick"
+    "PyQt6.QtQuickWidgets"
+    "PyQt6.QtWidgets"
+    "PyQt6.QtGui"
+    "PyQt6.QtWidgets"
+    "PyQt6.QtPrintSupport"
+  ]
+    ++ lib.optionals withWebSockets [
+      "PyQt6.QtWebSockets"
+      "PyQt6.QtWebChannel"
+    ]
+    ++ lib.optionals withMultimedia [
+      "PyQt6.QtMultimedia"
+      "PyQt6.QtMultimediaWidgets"
+    ]
+    ++ lib.optionals withConnectivity [
+      "PyQt6.QtBluetooth"
+      "PyQt6.QtNfc"
+      "PyQt6.QtSerialPort"
+    ]
+    ++ lib.optional withLocation "PyQt6.QtPositioning";
+
+  /*
+    TODO? check imports
+    QtDBus
+    QtOpenGL
+    QtOpenGLWidgets
+  */
+
+  meta = with lib; {
+    description = "Python bindings for Qt6";
+    homepage    = "https://riverbankcomputing.com/";
+    license     = licenses.gpl3Only;
+    platforms   = platforms.mesaPlatforms;
+    maintainers = with maintainers; [ nrdxp milahu ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyqt/debug-dbus-abi-version-blah.patch b/pkgs/development/python-modules/pyqt/debug-dbus-abi-version-blah.patch
new file mode 100644
index 000000000000..8e633d039920
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt/debug-dbus-abi-version-blah.patch
@@ -0,0 +1,73 @@
+diff --git a/project.py b/project.py
+index c4875c1..e7698da 100644
+--- a/project.py
++++ b/project.py
+@@ -1,19 +1,19 @@
+ # This is the PyQt6 build script.
+ #
+ # Copyright (c) 2022 Riverbank Computing Limited <info@riverbankcomputing.com>
+-# 
++#
+ # This file is part of PyQt6.
+-# 
++#
+ # This file may be used under the terms of the GNU General Public License
+ # version 3.0 as published by the Free Software Foundation and appearing in
+ # the file LICENSE included in the packaging of this file.  Please review the
+ # following information to ensure the GNU General Public License version 3.0
+ # requirements will be met: http://www.gnu.org/copyleft/gpl.html.
+-# 
++#
+ # If you do not wish to use this file under the terms of the GPL version 3.0
+ # then you may purchase a commercial license.  For more information contact
+ # info@riverbankcomputing.com.
+-# 
++#
+ # This file is provided AS IS with NO WARRANTY OF ANY KIND, INCLUDING THE
+ # WARRANTY OF DESIGN, MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE.
+ 
+@@ -167,9 +167,11 @@ del find_qt
+ 
+         # Automatically confirm the license if there might not be a command
+         # line option to do so.
+-        if tool == 'pep517':
++        if tool in {'pep517', 'wheel'}:
+             self.confirm_license = True
+ 
++        print(f"PyQt6 project.py: tool = {tool}")
++
+         self._check_license()
+ 
+         # Handle the platform tag.
+@@ -282,18 +284,31 @@ del find_qt
+         # Create the buildable.
+         sources_dir = os.path.join(self.root_dir, 'dbus')
+ 
++        print(f"PyQt6-6.3.0/project.py: dbus ...")
++        print(f"PyQt6-6.3.0/project.py: buildable = BuildableModule")
+         buildable = BuildableModule(self, 'dbus', 'dbus.mainloop.pyqt6',
+                 uses_limited_api=True)
++        print(f"PyQt6-6.3.0/project.py: buildable.builder_settings.append")
+         buildable.builder_settings.append('QT -= gui')
++        print(f"PyQt6-6.3.0/project.py: buildable.sources.extend")
+         buildable.sources.extend(glob.glob(os.path.join(sources_dir, '*.cpp')))
++        print(f"PyQt6-6.3.0/project.py: buildable.headers.extend")
+         buildable.headers.extend(glob.glob(os.path.join(sources_dir, '*.h')))
++        print(f"PyQt6-6.3.0/project.py: buildable.include_dirs.extend")
+         buildable.include_dirs.extend(dbus_inc_dirs)
++        print(f"PyQt6-6.3.0/project.py: buildable.library_dirs.extend")
+         buildable.library_dirs.extend(dbus_lib_dirs)
++        print(f"PyQt6-6.3.0/project.py: buildable.libraries.extend")
+         buildable.libraries.extend(dbus_libs)
++        print(f"PyQt6-6.3.0/project.py: buildable.debug")
+         buildable.debug = debug
+ 
++        print(f"PyQt6-6.3.0/project.py: self.buildables.append(buildable)")
+         self.buildables.append(buildable)
+ 
++        import traceback
++        traceback.print_stack()
++
+     def _add_plugin(self, name, user_name, target_name, target_subdir, debug):
+         """ Add a plugin to the project buildables. """
+ 
diff --git a/pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch b/pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch
new file mode 100644
index 000000000000..c77db8ddd120
--- /dev/null
+++ b/pkgs/development/python-modules/pyqt/pyqt6-fix-find-dbus-python.patch
@@ -0,0 +1,25 @@
+From 5b3c121dd238e3be427e9309faef9dfcae6c6a8e Mon Sep 17 00:00:00 2001
+From: Milan Hauth <milahu@gmail.com>
+Date: Mon, 13 Jun 2022 15:34:07 +0200
+Subject: [PATCH] fix: find dbus-python
+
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
+2.36.1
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
index df9cce4bdbe0..514c68e37c34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7928,8 +7928,12 @@ in {
 
   pyqt5 = callPackage ../development/python-modules/pyqt/5.nix { };
 
+  pyqt6 = callPackage ../development/python-modules/pyqt/6.nix { };
+
   pyqt5_sip = callPackage ../development/python-modules/pyqt/sip.nix { };
 
+  pyqt6_sip = callPackage ../development/python-modules/pyqt/sip6.nix { };
+
   pyqt5_with_qtmultimedia = self.pyqt5.override {
     withMultimedia = true;
   };
