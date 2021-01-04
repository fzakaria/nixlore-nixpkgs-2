From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] WIP Qt changes needed for Lomiri
Date: Mon, 04 Jan 2021 02:49:23 +0000
Message-ID: <108366.patch.b3ee7558475d@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/b3ee7558475d47907cc25124b850eac61bfeac34
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.15/default.nix           | 42 ++++++++++-
 .../qtbase.patch.d/0003-qtbase-mkspecs.patch  | 74 +++++++++++++------
 .../libraries/qt-5/5.15/qtfeedback.patch      | 26 +++++++
 .../libraries/qt-5/5.15/qtpim.patch           | 62 ++++++++++++++++
 .../libraries/qt-5/5.15/qtsystems.patch       | 51 +++++++++++++
 .../libraries/qt-5/modules/qtfeedback.nix     |  7 ++
 .../libraries/qt-5/modules/qtpim.nix          |  7 ++
 .../libraries/qt-5/modules/qtsystems.nix      | 13 ++++
 8 files changed, 256 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.15/qtfeedback.patch
 create mode 100644 pkgs/development/libraries/qt-5/5.15/qtpim.patch
 create mode 100644 pkgs/development/libraries/qt-5/5.15/qtsystems.patch
 create mode 100644 pkgs/development/libraries/qt-5/modules/qtfeedback.nix
 create mode 100644 pkgs/development/libraries/qt-5/modules/qtpim.nix
 create mode 100644 pkgs/development/libraries/qt-5/modules/qtsystems.nix

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 08fd3a9720cf..b68c5646eac0 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -37,6 +37,36 @@ let
 
   mirror = "https://download.qt.io";
   srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; } // {
+    # qtfeedback does not have any releases
+    qtfeedback = rec {
+      src = fetchFromGitHub {
+        owner = "qt";
+        repo = "qtfeedback";
+        rev = "a14bd0bb1373cde86e09e3619fb9dc70f34c71f2";
+        sha256 = "0kiiffvriagql1cark6g1qxy7l9c3q3s13cx3s2plbz19nlnikj7";
+      };
+      version = "2018-09-03";
+    };
+    # qtpim does not have any releases, latest HEAD includes Qt6 changes
+    qtpim = rec {
+      src = fetchFromGitHub {
+        owner = "qt";
+        repo = "qtpim";
+        rev = "8fec622c186d254bc9750606d54c32670a9046a5";
+        sha256 = "0h2fa3cki4hhmid1iab0a2pzqzaiv7lpg2ghp0m75x00viv9nr15";
+      };
+      version = "2019-06-18";
+    };
+    # qtsystems does not have any releases
+    qtsystems = rec {
+      src = fetchFromGitHub {
+        owner = "qt";
+        repo = "qtsystems";
+        rev = "e3332ee38d27a134cef6621fdaf36687af1b6f4a";
+        sha256 = "1z9h5skq3q6f9c9n8vmy8p5q7cyhvbdnr778lfc10343d20hkhrz";
+      };
+      version = "2019-01-03";
+    };
     # qtwebkit does not have an official release tarball on the qt mirror and is
     # mostly maintained by the community.
     qtwebkit = rec {
@@ -81,8 +111,11 @@ let
         ./qtbase.patch.d/0011-fix-header_module.patch
       ];
     qtdeclarative = [ ./qtdeclarative.patch ];
+    qtfeedback = [ ./qtfeedback.patch ];
+    qtpim = [ ./qtpim.patch ];
     qtscript = [ ./qtscript.patch ];
     qtserialport = [ ./qtserialport.patch ];
+    qtsystems = [ ./qtsystems.patch ];
     qtwebengine = [ ]
       ++ optional stdenv.isDarwin ./qtwebengine-darwin-no-platform-check.patch;
     qtwebkit = [
@@ -136,6 +169,7 @@ let
       qtconnectivity = callPackage ../modules/qtconnectivity.nix {};
       qtdeclarative = callPackage ../modules/qtdeclarative.nix {};
       qtdoc = callPackage ../modules/qtdoc.nix {};
+      qtfeedback = callPackage ../modules/qtfeedback.nix {};
       qtgraphicaleffects = callPackage ../modules/qtgraphicaleffects.nix {};
       qtimageformats = callPackage ../modules/qtimageformats.nix {};
       qtlocation = callPackage ../modules/qtlocation.nix {};
@@ -144,6 +178,7 @@ let
         inherit gstreamer gst-plugins-base;
       };
       qtnetworkauth = callPackage ../modules/qtnetworkauth.nix {};
+      qtpim = callPackage ../modules/qtpim.nix {};
       qtquick1 = null;
       qtquickcontrols = callPackage ../modules/qtquickcontrols.nix {};
       qtquickcontrols2 = callPackage ../modules/qtquickcontrols2.nix {};
@@ -153,6 +188,7 @@ let
       qtspeech = callPackage ../modules/qtspeech.nix {};
       qtsvg = callPackage ../modules/qtsvg.nix {};
       qtscxml = callPackage ../modules/qtscxml.nix {};
+      qtsystems = callPackage ../modules/qtsystems.nix {};
       qttools = callPackage ../modules/qttools.nix {};
       qttranslations = callPackage ../modules/qttranslations.nix {};
       qtvirtualkeyboard = callPackage ../modules/qtvirtualkeyboard.nix {};
@@ -168,9 +204,9 @@ let
 
       env = callPackage ../qt-env.nix {};
       full = env "qt-full-${qtbase.version}" ([
-        qtcharts qtconnectivity qtdeclarative qtdoc qtgraphicaleffects
-        qtimageformats qtlocation qtmultimedia qtquickcontrols qtquickcontrols2
-        qtscript qtsensors qtserialport qtsvg qttools qttranslations
+        qtcharts qtconnectivity qtdeclarative qtdoc qtfeedback qtgraphicaleffects
+        qtimageformats qtlocation qtmultimedia qtpim qtquickcontrols qtquickcontrols2
+        qtscript qtsensors qtserialport qtsvg qtsystems qttools qttranslations
         qtvirtualkeyboard qtwebchannel qtwebengine qtwebkit qtwebsockets
         qtwebview qtx11extras qtxmlpatterns
       ] ++ optional (!stdenv.isDarwin) qtwayland
diff --git a/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0003-qtbase-mkspecs.patch b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0003-qtbase-mkspecs.patch
index 9f8ef67ab5d9..7791efa9ae94 100644
--- a/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0003-qtbase-mkspecs.patch
+++ b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0003-qtbase-mkspecs.patch
@@ -1,7 +1,7 @@
-From 82771c437957b3684ce296997d795432756aa8b1 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Milan=20P=C3=A4ssler?= <me@pbb.lc>
-Date: Sat, 4 Apr 2020 00:25:52 +0200
-Subject: [PATCH 03/11] qtbase-mkspecs
+From a70860837a5944193eec49f0f6a6692c76ffb6ce Mon Sep 17 00:00:00 2001
+From: OPNA2608 <christoph.neidahl@gmail.com>
+Date: Fri, 18 Dec 2020 17:29:38 +0100
+Subject: [PATCH] qtbase mkspecs debugging
 
 ---
  mkspecs/features/create_cmake.prf             | 51 +++---------
@@ -12,13 +12,13 @@ Subject: [PATCH 03/11] qtbase-mkspecs
  mkspecs/features/qt_build_paths.prf           |  4 +-
  mkspecs/features/qt_docs.prf                  | 10 +--
  mkspecs/features/qt_example_installs.prf      |  2 +-
- mkspecs/features/qt_functions.prf             |  2 +-
+ mkspecs/features/qt_functions.prf             | 18 ++++-
  mkspecs/features/qt_installs.prf              | 22 ++---
  mkspecs/features/qt_plugin.prf                |  2 +-
- 11 files changed, 38 insertions(+), 141 deletions(-)
+ 11 files changed, 51 insertions(+), 144 deletions(-)
 
 diff --git a/mkspecs/features/create_cmake.prf b/mkspecs/features/create_cmake.prf
-index 24ed125f12..f0666a1986 100644
+index 24ed125f..f0666a19 100644
 --- a/mkspecs/features/create_cmake.prf
 +++ b/mkspecs/features/create_cmake.prf
 @@ -21,7 +21,7 @@ load(cmake_functions)
@@ -105,7 +105,7 @@ index 24ed125f12..f0666a1986 100644
  # We are generating cmake files. Most developers of Qt are not aware of cmake,
  # so we require automatic tests to be available. The only module which should
 diff --git a/mkspecs/features/data/cmake/Qt5BasicConfig.cmake.in b/mkspecs/features/data/cmake/Qt5BasicConfig.cmake.in
-index 309798a767..b6c3ab8609 100644
+index 309798a7..b6c3ab86 100644
 --- a/mkspecs/features/data/cmake/Qt5BasicConfig.cmake.in
 +++ b/mkspecs/features/data/cmake/Qt5BasicConfig.cmake.in
 @@ -2,30 +2,6 @@ if (CMAKE_VERSION VERSION_LESS 3.1.0)
@@ -265,7 +265,7 @@ index 309798a767..b6c3ab8609 100644
          set_target_properties(Qt5::${Plugin} PROPERTIES
              \"IMPORTED_LOCATION_${Configuration}\" ${imported_location}
 diff --git a/mkspecs/features/qml_module.prf b/mkspecs/features/qml_module.prf
-index c0b50416c9..cabe39b22e 100644
+index c0b50416..cabe39b2 100644
 --- a/mkspecs/features/qml_module.prf
 +++ b/mkspecs/features/qml_module.prf
 @@ -51,7 +51,7 @@ builtin_resources {
@@ -278,7 +278,7 @@ index c0b50416c9..cabe39b22e 100644
  qmlfiles.base = $$_PRO_FILE_PWD_
  qmlfiles.files = $$fq_aux_qml_files
 diff --git a/mkspecs/features/qml_plugin.prf b/mkspecs/features/qml_plugin.prf
-index 1b67435787..24a1f78c17 100644
+index 1b674357..24a1f78c 100644
 --- a/mkspecs/features/qml_plugin.prf
 +++ b/mkspecs/features/qml_plugin.prf
 @@ -50,7 +50,7 @@ load(qt_build_paths)
@@ -291,7 +291,7 @@ index 1b67435787..24a1f78c17 100644
  
  # Some final setup
 diff --git a/mkspecs/features/qt_app.prf b/mkspecs/features/qt_app.prf
-index 8354f30eea..62028fef8e 100644
+index 8354f30e..62028fef 100644
 --- a/mkspecs/features/qt_app.prf
 +++ b/mkspecs/features/qt_app.prf
 @@ -30,7 +30,7 @@ host_build:force_bootstrap {
@@ -304,7 +304,7 @@ index 8354f30eea..62028fef8e 100644
  }
  INSTALLS += target
 diff --git a/mkspecs/features/qt_build_paths.prf b/mkspecs/features/qt_build_paths.prf
-index 3bb3823a8e..655b7b7db8 100644
+index 3bb3823a..655b7b7d 100644
 --- a/mkspecs/features/qt_build_paths.prf
 +++ b/mkspecs/features/qt_build_paths.prf
 @@ -24,6 +24,6 @@ exists($$MODULE_BASE_INDIR/.git): \
@@ -317,7 +317,7 @@ index 3bb3823a8e..655b7b7db8 100644
 +    MODULE_QMAKE_OUTDIR = $$NIX_OUTPUT_OUT
  }
 diff --git a/mkspecs/features/qt_docs.prf b/mkspecs/features/qt_docs.prf
-index 095bf15dac..4cc977bea5 100644
+index 095bf15d..4cc977be 100644
 --- a/mkspecs/features/qt_docs.prf
 +++ b/mkspecs/features/qt_docs.prf
 @@ -65,7 +65,7 @@ QMAKE_DOCS_OUTPUTDIR = $$QMAKE_DOCS_BASE_OUTDIR/$$QMAKE_DOCS_TARGETDIR
@@ -356,7 +356,7 @@ index 095bf15dac..4cc977bea5 100644
      INSTALLS += inst_qch_docs
  
 diff --git a/mkspecs/features/qt_example_installs.prf b/mkspecs/features/qt_example_installs.prf
-index 15b373ba40..5c373fe1d5 100644
+index 15b373ba..5c373fe1 100644
 --- a/mkspecs/features/qt_example_installs.prf
 +++ b/mkspecs/features/qt_example_installs.prf
 @@ -91,7 +91,7 @@ sourcefiles += \
@@ -369,20 +369,48 @@ index 15b373ba40..5c373fe1d5 100644
  
  check_examples {
 diff --git a/mkspecs/features/qt_functions.prf b/mkspecs/features/qt_functions.prf
-index 7777e615bd..abeb03a663 100644
+index 7777e615..ad5818dc 100644
 --- a/mkspecs/features/qt_functions.prf
 +++ b/mkspecs/features/qt_functions.prf
-@@ -87,7 +87,7 @@ defineTest(qtHaveModule) {
+@@ -85,12 +85,20 @@ defineTest(qtHaveModule) {
+ 
+ # variable, default, [suffix for variable for system() use], [prepare primary variable for system() use]
  defineTest(qtPrepareTool) {
++    message("Looking for $${2}")
      cmd = $$eval(QT_TOOL.$${2}.binary)
++    message("-> $$cmd")
      isEmpty(cmd) {
 -        cmd = $$[QT_HOST_BINS]/$$2
-+        cmd = $$system("command -v $$2")
-         exists($${cmd}.pl) {
-             $${1}_EXE = $${cmd}.pl
-             cmd = perl -w $$system_path($${cmd}.pl)
+-        exists($${cmd}.pl) {
+-            $${1}_EXE = $${cmd}.pl
+-            cmd = perl -w $$system_path($${cmd}.pl)
++        message("cmd is empty")
++        cmd = $$system("command -v $${2}")
++        message("-> $$cmd")
++        isEmpty(cmd) {
++          message("cmd still empty")
++          cmd = $$system("command -v $${2}.pl")
++          message("-> $$cmd")
++          message("Must be: $${cmd}")
++          $${1}_EXE = $${cmd}
++          cmd = perl -w $$system_path($${cmd})
+         } else: contains(QMAKE_HOST.os, Windows) {
+             $${1}_EXE = $${cmd}.exe
+             cmd = $$system_path($${cmd}.exe)
+@@ -101,9 +109,11 @@ defineTest(qtPrepareTool) {
+             }
+             $${1}_EXE = $$cmd
+         } else {
++            message("$${cmd} exists")
+             $${1}_EXE = $$cmd
+         }
+     } else {
++        message("$${cmd} exists")
+         $${1}_EXE = $$last(cmd)
+     }
+     export($${1}_EXE)
 diff --git a/mkspecs/features/qt_installs.prf b/mkspecs/features/qt_installs.prf
-index 1ebca17366..a8f958eae8 100644
+index 1ebca173..a8f958ea 100644
 --- a/mkspecs/features/qt_installs.prf
 +++ b/mkspecs/features/qt_installs.prf
 @@ -12,16 +12,10 @@
@@ -447,7 +475,7 @@ index 1ebca17366..a8f958eae8 100644
          INSTALLS += privpritarget
      }
 diff --git a/mkspecs/features/qt_plugin.prf b/mkspecs/features/qt_plugin.prf
-index 573d717eea..024c624cb6 100644
+index 573d717e..024c624c 100644
 --- a/mkspecs/features/qt_plugin.prf
 +++ b/mkspecs/features/qt_plugin.prf
 @@ -88,7 +88,7 @@ CONFIG(static, static|shared)|prefix_build {
@@ -460,5 +488,5 @@ index 573d717eea..024c624cb6 100644
  
  qt_libinfix_plugins: TARGET = $$TARGET$$QT_LIBINFIX
 -- 
-2.25.4
+2.28.0
 
diff --git a/pkgs/development/libraries/qt-5/5.15/qtfeedback.patch b/pkgs/development/libraries/qt-5/5.15/qtfeedback.patch
new file mode 100644
index 000000000000..726d39bce3e6
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/qtfeedback.patch
@@ -0,0 +1,26 @@
+From e8ee1f98fa1d013642ea36183f15cb76debcbc06 Mon Sep 17 00:00:00 2001
+From: OPNA2608 <christoph.neidahl@gmail.com>
+Date: Thu, 24 Dec 2020 03:16:14 +0100
+Subject: [PATCH] Add git_build to fix lack of .git dir
+
+---
+ src/feedback/feedback.pro | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/src/feedback/feedback.pro b/src/feedback/feedback.pro
+index 06350fd..949c5f9 100644
+--- a/src/feedback/feedback.pro
++++ b/src/feedback/feedback.pro
+@@ -6,7 +6,9 @@ QMAKE_DOCS = $$PWD/../../doc/qtfeedback.qdocconf
+ MODULE_PLUGIN_TYPES = \
+     feedback
+ 
++CONFIG += git_build
+ load(qt_module)
++load(qt_module_headers)
+ 
+ PUBLIC_HEADERS += qfeedbackglobal.h \
+                   qfeedbackactuator.h \
+-- 
+2.29.2
+
diff --git a/pkgs/development/libraries/qt-5/5.15/qtpim.patch b/pkgs/development/libraries/qt-5/5.15/qtpim.patch
new file mode 100644
index 000000000000..507118285e8c
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/qtpim.patch
@@ -0,0 +1,62 @@
+From 2f58c1295b95a6adf0be4b7ad34e97b51617a84e Mon Sep 17 00:00:00 2001
+From: OPNA2608 <christoph.neidahl@gmail.com>
+Date: Fri, 18 Dec 2020 21:01:17 +0100
+Subject: [PATCH] Add git_build to fix lack of .git dir
+
+---
+ src/contacts/contacts.pro               | 2 ++
+ src/organizer/organizer.pro             | 2 ++
+ src/versit/versit.pro                   | 2 ++
+ src/versitorganizer/versitorganizer.pro | 2 ++
+ 4 files changed, 8 insertions(+)
+
+diff --git a/src/contacts/contacts.pro b/src/contacts/contacts.pro
+index 55226af7..9e7f2ee6 100644
+--- a/src/contacts/contacts.pro
++++ b/src/contacts/contacts.pro
+@@ -80,4 +80,6 @@ SOURCES += \
+ 
+ HEADERS += $$PUBLIC_HEADERS $$PRIVATE_HEADERS
+ 
++CONFIG += git_build
+ load(qt_module)
++load(qt_module_headers)
+diff --git a/src/organizer/organizer.pro b/src/organizer/organizer.pro
+index 8038914f..e3fbc42d 100644
+--- a/src/organizer/organizer.pro
++++ b/src/organizer/organizer.pro
+@@ -67,4 +67,6 @@ SOURCES += \
+ 
+ HEADERS += $$PUBLIC_HEADERS $$PRIVATE_HEADERS
+ 
++CONFIG += git_build
+ load(qt_module)
++load(qt_module_headers)
+diff --git a/src/versit/versit.pro b/src/versit/versit.pro
+index c91928cb..2e30d677 100644
+--- a/src/versit/versit.pro
++++ b/src/versit/versit.pro
+@@ -57,4 +57,6 @@ SOURCES += \
+ 
+ HEADERS += $$PUBLIC_HEADERS $$PRIVATE_HEADERS
+ 
++CONFIG += git_build
+ load(qt_module)
++load(qt_module_headers)
+diff --git a/src/versitorganizer/versitorganizer.pro b/src/versitorganizer/versitorganizer.pro
+index d39ac819..d00a165d 100644
+--- a/src/versitorganizer/versitorganizer.pro
++++ b/src/versitorganizer/versitorganizer.pro
+@@ -1,7 +1,9 @@
+ TARGET = QtVersitOrganizer
+ QT = core versit-private organizer
+ 
++CONFIG += git_build
+ load(qt_module)
++load(qt_module_headers)
+ 
+ PUBLIC_HEADERS += \
+     qversitorganizerglobal.h \
+-- 
+2.28.0
+
diff --git a/pkgs/development/libraries/qt-5/5.15/qtsystems.patch b/pkgs/development/libraries/qt-5/5.15/qtsystems.patch
new file mode 100644
index 000000000000..595574550acd
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/qtsystems.patch
@@ -0,0 +1,51 @@
+From fdae65c5f02c6aff8521ca284d85e5707f296219 Mon Sep 17 00:00:00 2001
+From: OPNA2608 <christoph.neidahl@gmail.com>
+Date: Sat, 19 Dec 2020 14:36:12 +0100
+Subject: [PATCH] Add git_build to fix lack of .git dir
+
+---
+ src/publishsubscribe/publishsubscribe.pro | 3 ++-
+ src/serviceframework/serviceframework.pro | 2 ++
+ src/systeminfo/systeminfo.pro             | 2 ++
+ 3 files changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/src/publishsubscribe/publishsubscribe.pro b/src/publishsubscribe/publishsubscribe.pro
+index 9ef482b..b58fb05 100644
+--- a/src/publishsubscribe/publishsubscribe.pro
++++ b/src/publishsubscribe/publishsubscribe.pro
+@@ -47,5 +47,6 @@ HEADERS += $$PUBLIC_HEADERS $$PRIVATE_HEADERS
+ 
+ QMAKE_DOCS = $$PWD/../../doc/config/publishsubscribe/qtpublishsubscribe.qdocconf
+ 
++CONFIG += git_build
+ load(qt_module)
+-
++load(qt_module_headers)
+diff --git a/src/serviceframework/serviceframework.pro b/src/serviceframework/serviceframework.pro
+index 19aa1c0..f3eac85 100644
+--- a/src/serviceframework/serviceframework.pro
++++ b/src/serviceframework/serviceframework.pro
+@@ -48,4 +48,6 @@ HEADERS += $$PUBLIC_HEADERS $$PRIVATE_HEADERS \
+ 
+ QMAKE_DOCS = $$PWD/../../doc/config/serviceframework/qtserviceframework.qdocconf
+ 
++CONFIG += git_build
+ load(qt_module)
++load(qt_module_headers)
+diff --git a/src/systeminfo/systeminfo.pro b/src/systeminfo/systeminfo.pro
+index b174085..67fbd87 100644
+--- a/src/systeminfo/systeminfo.pro
++++ b/src/systeminfo/systeminfo.pro
+@@ -282,7 +282,9 @@ simulator {
+ QMAKE_DOCS = $$PWD/../../doc/config/systeminfo/qtsysteminfo.qdocconf
+ 
+ HEADERS += $$PUBLIC_HEADERS $$PRIVATE_HEADERS
++CONFIG += git_build
+ load(qt_module)
++load(qt_module_headers)
+ 
+ # This must be done after loading qt_module.prf
+ config_bluez | win32 {
+-- 
+2.28.0
+
diff --git a/pkgs/development/libraries/qt-5/modules/qtfeedback.nix b/pkgs/development/libraries/qt-5/modules/qtfeedback.nix
new file mode 100644
index 000000000000..002c501decc5
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/modules/qtfeedback.nix
@@ -0,0 +1,7 @@
+{ qtModule, qtbase, qtdeclarative }:
+
+qtModule {
+  name = "qtfeedback";
+  qtInputs = [ qtbase qtdeclarative ];
+  outputs = [ "out" "dev" "bin" ];
+}
diff --git a/pkgs/development/libraries/qt-5/modules/qtpim.nix b/pkgs/development/libraries/qt-5/modules/qtpim.nix
new file mode 100644
index 000000000000..ff3619ee230e
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/modules/qtpim.nix
@@ -0,0 +1,7 @@
+{ qtModule, qtbase, qtdeclarative, qtdoc }:
+
+qtModule {
+  name = "qtpim";
+  qtInputs = [ qtbase qtdeclarative qtdoc ];
+  outputs = [ "out" "dev" "bin" ];
+}
diff --git a/pkgs/development/libraries/qt-5/modules/qtsystems.nix b/pkgs/development/libraries/qt-5/modules/qtsystems.nix
new file mode 100644
index 000000000000..c930f2dde905
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/modules/qtsystems.nix
@@ -0,0 +1,13 @@
+{ qtModule, qtbase
+, pkg-config
+, bluez, udev, libevdev, xorg, mir_1 }:
+
+qtModule {
+  name = "qtsystems";
+  qtInputs = [ qtbase ];
+  outputs = [ "out" "dev" "bin" ];
+  nativeBuildInputs = [ pkg-config ];
+  propagatedBuildInputs = [
+    bluez udev libevdev xorg.libX11 mir_1
+  ];
+}
