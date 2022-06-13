From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] qt6.qtdeclarative: add patch: fix qt6_add_qml_module
Date: Mon, 13 Jun 2022 14:53:42 +0000
Message-ID: <177530.patch.db57e21e3bde@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530/commits/db57e21e3bde7164543d3c4ad8da252ed8e06431
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-foreach-qt_additional_packages_prefix_paths.patch | 11 +++++++++++
 .../libraries/qt-6/modules/qtdeclarative.nix          |  5 +++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtdeclarative.fix-cmake-foreach-qt_additional_packages_prefix_paths.patch

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.fix-cmake-foreach-qt_additional_packages_prefix_paths.patch b/pkgs/development/libraries/qt-6/modules/qtdeclarative.fix-cmake-foreach-qt_additional_packages_prefix_paths.patch
new file mode 100644
index 000000000000..5fbc8c497b87
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative.fix-cmake-foreach-qt_additional_packages_prefix_paths.patch
@@ -0,0 +1,11 @@
+--- a/src/qml/Qt6QmlMacros.cmake
++++ b/src/qml/Qt6QmlMacros.cmake
+@@ -2407,7 +2407,7 @@
+         # We have multiple installation prefixes: one per Qt repository (conan). Add those that have
+         # a "qml" subdirectory.
+         set(qml_import_paths)
+-        foreach(root IN ITEMS "${QT6_INSTALL_PREFIX};${_qt_additional_packages_prefix_paths}")
++        foreach(root IN ITEMS ${QT6_INSTALL_PREFIX} ${_qt_additional_packages_prefix_paths})
+             set(candidate "${root}/${QT6_INSTALL_QML}")
+             if(IS_DIRECTORY "${candidate}")
+                 list(APPEND qml_import_paths "${candidate}")
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
index 3f691894ff86..1c3668b0b2a6 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
@@ -9,6 +9,11 @@ qtModule {
   pname = "qtdeclarative";
   qtInputs = [ qtbase qtshadertools ];
   propagatedBuildInputs = [ openssl python3 ];
+  patches = [
+    # TODO remove on qt 6.4
+    # https://bugreports.qt.io/browse/QTBUG-104928
+    ./qtdeclarative.fix-cmake-foreach-qt_additional_packages_prefix_paths.patch
+  ];
   preConfigure = ''
     export LD_LIBRARY_PATH="$PWD/build/lib''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
   '';
