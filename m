From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] qt6.qtbase: qmake: read config from env vars
Date: Sat, 16 Oct 2021 14:45:49 +0000
Message-ID: <141883.patch.318aee7faa79@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/318aee7faa7967aac7f6c1d9535821aec3a510e4
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/6.2/default.nix            |  1 +
 .../qt-6/6.2/qtbase-qmake-use-env-vars.patch  | 27 +++++++++++++++++++
 .../libraries/qt-6/modules/qtbase.nix         |  6 ++++-
 3 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/qt-6/6.2/qtbase-qmake-use-env-vars.patch

diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
index 0b3d8a3f4d04..3fad6f7adf15 100644
--- a/pkgs/development/libraries/qt-6/6.2/default.nix
+++ b/pkgs/development/libraries/qt-6/6.2/default.nix
@@ -113,6 +113,7 @@ let
         inherit (darwin.apple_sdk.frameworks) AGL AppKit ApplicationServices Carbon Cocoa CoreAudio CoreBluetooth
           CoreLocation CoreServices DiskArbitration Foundation OpenGL MetalKit IOKit;
         inherit (darwin) libobjc;
+        patches = [ ./qtbase-qmake-use-env-vars.patch ];
       };
 
       qt3d = callPackage ../modules/qt3d.nix {};
diff --git a/pkgs/development/libraries/qt-6/6.2/qtbase-qmake-use-env-vars.patch b/pkgs/development/libraries/qt-6/6.2/qtbase-qmake-use-env-vars.patch
new file mode 100644
index 000000000000..01e8dc0af790
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/6.2/qtbase-qmake-use-env-vars.patch
@@ -0,0 +1,27 @@
+# allow to set qmake variables via environment variables
+# for example QT_INSTALL_HEADERS
+#
+diff --git a/qmake/property.cpp b/qmake/property.cpp
+index 2a1c4170..9f88aeae 100644
+--- a/qmake/property.cpp
++++ b/qmake/property.cpp
+@@ -82,6 +82,19 @@ void QMakeProperty::reload()
+     QMakeLibraryInfo::reload();
+     for (unsigned i = 0; i < sizeof(propList)/sizeof(propList[0]); i++) {
+         QString name = QString::fromLatin1(propList[i].name);
++
++        QString env_val = qgetenv(propList[i].name);
++        if (env_val.length() > 0) {
++            // use value from environment variable
++            //std::cout << "qmake/property.cpp env_val[" << qPrintable(name) << "] = " << qPrintable(env_val) << "\n";
++            m_values[ProKey(name)] = env_val;
++            m_values[ProKey(name + "/src")] = env_val;
++            m_values[ProKey(name + "/get")] = env_val;
++            m_values[ProKey(name + "/dev")] = env_val;
++            m_values[ProKey(name + "/raw")] = env_val;
++            continue;
++        }
++
+         if (!propList[i].singular) {
+             m_values[ProKey(name + "/src")] = QMakeLibraryInfo::rawLocation(
+                     propList[i].loc, QMakeLibraryInfo::EffectiveSourcePaths);
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 24100dda7e63..33a11075ced8 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -9,6 +9,7 @@ nix-shell -p cmake pkg-config dbus glib udev fontconfig freetype    libxkbcommon
 
 { stdenv, lib
 , src, patches ? [], version, qtCompatVersion
+, makeWrapper
 
 , coreutils, bison, flex, gdb, gperf, lndir, perl, pkg-config, python3
 , python3Packages # debug: split ninja build
@@ -149,7 +150,7 @@ qtbaseDrv = stdenv.mkDerivation rec {
     ] ++ lib.optional libGLSupported libGL
   );
 
-  buildInputs = [ python3 at-spi2-core ]
+  buildInputs = [ python3 at-spi2-core makeWrapper ]
     ++ lib.optionals (!stdenv.isDarwin)
     (
       [ libinput ]
@@ -615,6 +616,9 @@ qtbaseDrv = stdenv.mkDerivation rec {
       echo FIXME preInstall remove failed
     }
 
+    wrapProgram $dev/bin/qmake \
+      --set QT_INSTALL_HEADERS $dev/include
+
     echo postInstall done
   '';
 
