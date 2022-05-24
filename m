From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtbase: add patch: use qt.conf from NIXOS_QT_CONF
Date: Tue, 24 May 2022 19:36:39 +0000
Message-ID: <174306.patch.5ed7e9feba54@nixpkgs.nixlore.dev>
In-Reply-To: <174306@nixpkgs.nixlore.dev>
References: <174306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174306/commits/5ed7e9feba54af9421083f5363ee3fa1861629ef
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix   |  3 +
 .../libraries/qt-6/qtbase-qtconf.patch        | 86 +++++++++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/qtbase-qtconf.patch

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 231c82cf6e76..d481841a090a 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -48,6 +48,9 @@ let
         withGtk3 = true;
         inherit (srcs.qtbase) src version;
         inherit bison cups harfbuzz libGL dconf gtk3 developerBuild cmake;
+        patches = [
+          ./qtbase-qtconf.patch
+        ];
       };
 
       qt3d = callPackage ./modules/qt3d.nix { };
diff --git a/pkgs/development/libraries/qt-6/qtbase-qtconf.patch b/pkgs/development/libraries/qt-6/qtbase-qtconf.patch
new file mode 100644
index 000000000000..e0ebd08ea51d
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/qtbase-qtconf.patch
@@ -0,0 +1,86 @@
+set qt paths without modifying the filesystem
+
+usage:
+makeWrapper --set QT_CONF /path/to/qt.conf
+
+limitations:
+same as qt.conf:
+* every key can have only one path, not a list of paths
+* with an empty qt.conf, Prefix defaults to $PWD
+
+docs:
+https://doc.qt.io/qt-6/qt-conf.html
+
+--- qtbase-everywhere-src-6.3.0/src/corelib/global/qlibraryinfo.cpp
++++ qtbase-everywhere-src-6.3.0/src/corelib/global/qlibraryinfo.cpp
+@@ -54,6 +54,9 @@
+ #include "archdetect.cpp"
+ #include "qconfig.cpp"
+ 
++#include <iostream> // std::cerr
++#include <iomanip> // std::setw std::left
++
+ #ifdef Q_OS_DARWIN
+ #  include "private/qcore_mac_p.h"
+ #endif // Q_OS_DARWIN
+@@ -126,6 +129,26 @@
+     if (QLibraryInfoPrivate::qtconfManualPath)
+         return new QSettings(*QLibraryInfoPrivate::qtconfManualPath, QSettings::IniFormat);
+ 
++    // use qt.conf path from environment variable NIXOS_QT_CONF
++    // otherwise, use dirname(argv[0])/qt.conf
++    QString qtconfigNixos = qgetenv("NIXOS_QT_CONF");
++    QString qtconfigNixosDebug = qgetenv("NIXOS_QT_CONF_DEBUG");
++    if (!qtconfigNixos.isEmpty()) {
++        if (QFile::exists(qtconfigNixos)) {
++            if (qtconfigNixosDebug == "1")
++                std::cerr << "NIXOS_QT_CONF_DEBUG: loading qt.conf from " << qtconfigNixos.toStdString() << std::endl;
++            return new QSettings(qtconfigNixos, QSettings::IniFormat);
++        }
++        else {
++            if (qtconfigNixosDebug == "1")
++                std::cerr << "NIXOS_QT_CONF_DEBUG: not found qt.conf in " << qtconfigNixos.toStdString() << " -> ignoring" << std::endl;
++        }
++    }
++    else {
++        if (qtconfigNixosDebug == "1")
++            std::cerr << "NIXOS_QT_CONF_DEBUG: NIXOS_QT_CONF is empty" << std::endl;
++    }
++
+     QString qtconfig = QStringLiteral(":/qt/etc/qt.conf");
+     if (QFile::exists(qtconfig))
+         return new QSettings(qtconfig, QSettings::IniFormat);
+@@ -628,6 +651,33 @@
+         }
+         ret = QDir::cleanPath(baseDir + QLatin1Char('/') + ret);
+     }
++
++#if QT_CONFIG(settings)
++    static bool qtconfigNixosDebugDone = false;
++    if (!qtconfigNixosDebugDone) {
++        qtconfigNixosDebugDone = true;
++        QString qtconfigNixosDebug = qgetenv("NIXOS_QT_CONF_DEBUG");
++        if (qtconfigNixosDebug == "1") {
++            std::cerr << "NIXOS_QT_CONF_DEBUG: QLibraryInfo paths:" << std::endl;
++            #define P(K) std::cout << "NIXOS_QT_CONF_DEBUG: " << std::left << std::setw(22) \
++                << #K << " = " << QLibraryInfo::path(QLibraryInfo::K).toStdString() << std::endl;
++            P(PrefixPath)
++            P(DocumentationPath)
++            P(HeadersPath)
++            P(LibrariesPath)
++            P(LibraryExecutablesPath)
++            P(BinariesPath)
++            P(PluginsPath)
++            P(QmlImportsPath)
++            P(ArchDataPath)
++            P(DataPath)
++            P(TranslationsPath)
++            P(ExamplesPath)
++            P(TestsPath)
++            P(SettingsPath) // not on windows
++        }
++    }
++#endif // settings
+     return ret;
+ }
+ 
