From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] debug qtc.qbs qtcreator.pri
Date: Fri, 02 Sep 2022 20:01:33 +0000
Message-ID: <189504.patch.66ad69f5a34f@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/66ad69f5a34fc10d2a0850329bf3fad42f8c747a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix  |   2 +
 pkgs/development/tools/qtcreator/qtc.qbs      | 108 +++++++
 .../development/tools/qtcreator/qtcreator.pri | 291 ++++++++++++++++++
 3 files changed, 401 insertions(+)
 create mode 100644 pkgs/development/tools/qtcreator/qtc.qbs
 create mode 100644 pkgs/development/tools/qtcreator/qtcreator.pri

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index df478d3becd2..5e66d662e966 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -75,6 +75,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     cp -v ${./icore.cpp} src/plugins/coreplugin/icore.cpp
+    cp -v ${./qtc.qbs} qbs/modules/qtc/qtc.qbs
+    cp -v ${./qtcreator.pri} qtcreator.pri
   '';
 
   #buildFlags = optional withDocumentation "docs";
diff --git a/pkgs/development/tools/qtcreator/qtc.qbs b/pkgs/development/tools/qtcreator/qtc.qbs
new file mode 100644
index 000000000000..527bfe5e6ddf
--- /dev/null
+++ b/pkgs/development/tools/qtcreator/qtc.qbs
@@ -0,0 +1,108 @@
+import qbs
+import qbs.Environment
+import qbs.FileInfo
+import qbs.Utilities
+
+Module {
+    Depends { name: "cpp"; required: false }
+
+    property string qtcreator_display_version: '9.0.1'
+    property string ide_version_major: '9'
+    property string ide_version_minor: '0'
+    property string ide_version_release: '1'
+    property string qtcreator_version: ide_version_major + '.' + ide_version_minor + '.'
+                                       + ide_version_release
+
+    property string ide_compat_version_major: '9'
+    property string ide_compat_version_minor: '0'
+    property string ide_compat_version_release: '0'
+    property string qtcreator_compat_version: ide_compat_version_major + '.'
+            + ide_compat_version_minor + '.' + ide_compat_version_release
+
+    property string qtcreator_copyright_year: '2022'
+    property string qtcreator_copyright_string: "(C) " + qtcreator_copyright_year + " The Qt Company Ltd"
+
+    property string ide_display_name: 'Qt Creator'
+    property string ide_id: 'qtcreator'
+    property string ide_cased_id: 'QtCreator'
+    property string ide_bundle_identifier: 'org.qt-project.qtcreator'
+
+    property string libDirName: "lib"
+    property string ide_app_path: qbs.targetOS.contains("macos") ? "" : "bin"
+    property string ide_app_target: qbs.targetOS.contains("macos") ? ide_display_name : ide_id
+    property string ide_library_path: {
+        if (qbs.targetOS.contains("macos"))
+            return ide_app_target + ".app/Contents/Frameworks"
+        else if (qbs.targetOS.contains("windows"))
+            return ide_app_path
+        else
+            return libDirName + "/qtcreator"
+    }
+    property string ide_plugin_path: {
+        if (qbs.targetOS.contains("macos"))
+            return ide_app_target + ".app/Contents/PlugIns"
+        else if (qbs.targetOS.contains("windows"))
+            return libDirName + "/qtcreator/plugins"
+        else
+            return ide_library_path + "/plugins"
+    }
+    property string ide_data_path: qbs.targetOS.contains("macos")
+            ? ide_app_target + ".app/Contents/Resources"
+            : "share/qtcreator"
+    property string ide_libexec_path: qbs.targetOS.contains("macos")
+            ? ide_data_path + "/libexec" : qbs.targetOS.contains("windows")
+            ? ide_app_path
+            : "libexec/qtcreator"
+    property string ide_bin_path: qbs.targetOS.contains("macos")
+            ? ide_app_target + ".app/Contents/MacOS"
+            : ide_app_path
+    property string ide_doc_path: qbs.targetOS.contains("macos")
+            ? ide_data_path + "/doc"
+            : "share/doc/qtcreator"
+    property string ide_include_path: "include"
+    property string ide_qbs_resources_path: "qbs-resources"
+    property string ide_qbs_modules_path: ide_qbs_resources_path + "/modules"
+    property string ide_qbs_imports_path: ide_qbs_resources_path + "/imports"
+    property string ide_shared_sources_path: "src/shared"
+
+    property string litehtmlInstallDir: Environment.getEnv("LITEHTML_INSTALL_DIR")
+
+    property bool enableAddressSanitizer: false
+    property bool enableUbSanitizer: false
+    property bool enableThreadSanitizer: false
+
+    property bool preferSystemSyntaxHighlighting: true
+
+    property bool make_dev_package: false
+
+    // Will be replaced when creating modules from products
+    property string export_data_base: project.ide_source_tree + "/share/qtcreator"
+
+    property bool testsEnabled: Environment.getEnv("TEST") || qbs.buildVariant === "debug"
+    property stringList generalDefines: [
+        "QT_CREATOR",
+        'IDE_LIBRARY_BASENAME="' + libDirName + '"',
+        'RELATIVE_PLUGIN_PATH="' + FileInfo.relativePath('/' + ide_bin_path,
+                                                         '/' + ide_plugin_path) + '"',
+        'RELATIVE_LIBEXEC_PATH="' + FileInfo.relativePath('/' + ide_bin_path,
+                                                          '/' + ide_libexec_path) + '"',
+        'RELATIVE_DATA_PATH="' + FileInfo.relativePath('/' + ide_bin_path,
+                                                       '/' + ide_data_path) + '"',
+        'RELATIVE_DOC_PATH="' + FileInfo.relativePath('/' + ide_bin_path, '/' + ide_doc_path) + '"',
+        "QT_NO_CAST_TO_ASCII",
+        "QT_RESTRICTED_CAST_FROM_ASCII",
+        "QT_DISABLE_DEPRECATED_BEFORE=0x050900",
+        "QT_USE_QSTRINGBUILDER",
+    ].concat(testsEnabled ? ["WITH_TESTS"] : [])
+     .concat(qbs.toolchain.contains("msvc") ? ["_CRT_SECURE_NO_WARNINGS"] : [])
+     .concat((qbs.toolchain.contains("msvc") && Utilities.versionCompare(qbs.version, "1.23.2") < 0)
+        ? ["_ENABLE_EXTENDED_ALIGNED_STORAGE"] : [])
+
+    Properties {
+        condition: cpp.present && qbs.toolchain.contains("msvc") && product.Qt
+                   && Utilities.versionCompare(Qt.core.version, "6.3") >= 0
+                   && Utilities.versionCompare(cpp.compilerVersion, "19.10") >= 0
+                   && Utilities.versionCompare(qbs.version, "1.23") < 0
+        cpp.cxxFlags: "/permissive-"
+    }
+}
diff --git a/pkgs/development/tools/qtcreator/qtcreator.pri b/pkgs/development/tools/qtcreator/qtcreator.pri
new file mode 100644
index 000000000000..a03d88ad310c
--- /dev/null
+++ b/pkgs/development/tools/qtcreator/qtcreator.pri
@@ -0,0 +1,291 @@
+!isEmpty(QTCREATOR_PRI_INCLUDED):error("qtcreator.pri already included")
+QTCREATOR_PRI_INCLUDED = 1
+
+include($$PWD/qtcreator_ide_branding.pri)
+!isEmpty(IDE_BRANDING_PRI): include($$IDE_BRANDING_PRI)
+
+include(qtcreator_testvars.pri)
+
+PRODUCT_BUNDLE_IDENTIFIER=$${PRODUCT_BUNDLE_ORGANIZATION}.$${IDE_ID}
+VERSION = $$QTCREATOR_VERSION
+
+# include c++1z as an alias for c++17 for compatibility for older Qt versions
+# that we use for sdktool
+CONFIG += c++17 c++1z
+
+defineReplace(qtLibraryTargetName) {
+   unset(LIBRARY_NAME)
+   LIBRARY_NAME = $$1
+   CONFIG(debug, debug|release) {
+      !debug_and_release|build_pass {
+          mac:RET = $$member(LIBRARY_NAME, 0)_debug
+              else:win32:RET = $$member(LIBRARY_NAME, 0)d
+      }
+   }
+   isEmpty(RET):RET = $$LIBRARY_NAME
+   return($$RET)
+}
+
+defineReplace(qtLibraryName) {
+   RET = $$qtLibraryTargetName($$1)
+   win32 {
+      VERSION_LIST = $$split(QTCREATOR_VERSION, .)
+      RET = $$RET$$first(VERSION_LIST)
+   }
+   return($$RET)
+}
+
+defineTest(minQtVersion) {
+    maj = $$1
+    min = $$2
+    patch = $$3
+    isEqual(QT_MAJOR_VERSION, $$maj) {
+        isEqual(QT_MINOR_VERSION, $$min) {
+            isEqual(QT_PATCH_VERSION, $$patch) {
+                return(true)
+            }
+            greaterThan(QT_PATCH_VERSION, $$patch) {
+                return(true)
+            }
+        }
+        greaterThan(QT_MINOR_VERSION, $$min) {
+            return(true)
+        }
+    }
+    greaterThan(QT_MAJOR_VERSION, $$maj) {
+        return(true)
+    }
+    return(false)
+}
+
+# For use in custom compilers which just copy files
+defineReplace(stripSrcDir) {
+    return($$relative_path($$absolute_path($$1, $$OUT_PWD), $$_PRO_FILE_PWD_))
+}
+
+darwin:!minQtVersion(5, 7, 0) {
+    # Qt 5.6 still sets deployment target 10.7, which does not work
+    # with all C++11/14 features (e.g. std::future)
+    QMAKE_MACOSX_DEPLOYMENT_TARGET = 10.8
+}
+
+isEmpty(IDE_LIBRARY_BASENAME) {
+    IDE_LIBRARY_BASENAME = lib
+}
+
+equals(TEST, 1) {
+    QT +=testlib
+    DEFINES += WITH_TESTS
+}
+
+IDE_SOURCE_TREE = $$PWD
+isEmpty(IDE_BUILD_TREE) {
+    sub_dir = $$_PRO_FILE_PWD_
+    sub_dir ~= s,^$$re_escape($$PWD),,
+    IDE_BUILD_TREE = $$clean_path($$OUT_PWD)
+    IDE_BUILD_TREE ~= s,$$re_escape($$sub_dir)$,,
+}
+
+IDE_APP_PATH = $$IDE_BUILD_TREE/bin
+osx {
+    IDE_APP_TARGET   = "$$IDE_DISPLAY_NAME"
+
+    # check if IDE_BUILD_TREE is actually an existing Qt Creator.app,
+    # for building against a binary package
+    exists($$IDE_BUILD_TREE/Contents/MacOS/$$IDE_APP_TARGET): IDE_APP_BUNDLE = $$IDE_BUILD_TREE
+    else: IDE_APP_BUNDLE = $$IDE_APP_PATH/$${IDE_APP_TARGET}.app
+
+    # set output path if not set manually
+    isEmpty(IDE_OUTPUT_PATH): IDE_OUTPUT_PATH = $$IDE_APP_BUNDLE/Contents
+
+    IDE_LIBRARY_PATH = $$IDE_OUTPUT_PATH/Frameworks
+    IDE_PLUGIN_PATH  = $$IDE_OUTPUT_PATH/PlugIns
+    IDE_LIBEXEC_PATH = $$IDE_OUTPUT_PATH/Resources/libexec
+    IDE_DATA_PATH    = $$IDE_OUTPUT_PATH/Resources
+    IDE_DOC_PATH     = $$IDE_DATA_PATH/doc
+    IDE_BIN_PATH     = $$IDE_OUTPUT_PATH/MacOS
+    copydata = 1
+
+    LINK_LIBRARY_PATH = $$IDE_APP_BUNDLE/Contents/Frameworks
+    LINK_PLUGIN_PATH  = $$IDE_APP_BUNDLE/Contents/PlugIns
+
+    INSTALL_LIBRARY_PATH = $$QTC_PREFIX/$${IDE_APP_TARGET}.app/Contents/Frameworks
+    INSTALL_PLUGIN_PATH  = $$QTC_PREFIX/$${IDE_APP_TARGET}.app/Contents/PlugIns
+    INSTALL_LIBEXEC_PATH = $$QTC_PREFIX/$${IDE_APP_TARGET}.app/Contents/Resources/libexec
+    INSTALL_DATA_PATH    = $$QTC_PREFIX/$${IDE_APP_TARGET}.app/Contents/Resources
+    INSTALL_DOC_PATH     = $$INSTALL_DATA_PATH/doc
+    INSTALL_BIN_PATH     = $$QTC_PREFIX/$${IDE_APP_TARGET}.app/Contents/MacOS
+    INSTALL_APP_PATH     = $$QTC_PREFIX/
+} else {
+    contains(TEMPLATE, vc.*):vcproj = 1
+    IDE_APP_TARGET   = $$IDE_ID
+
+    # target output path if not set manually
+    isEmpty(IDE_OUTPUT_PATH): IDE_OUTPUT_PATH = $$IDE_BUILD_TREE
+
+    IDE_LIBRARY_PATH = $$IDE_OUTPUT_PATH/$$IDE_LIBRARY_BASENAME/qtcreator
+    IDE_PLUGIN_PATH  = $$IDE_LIBRARY_PATH/plugins
+    IDE_DATA_PATH    = $$IDE_OUTPUT_PATH/share/qtcreator
+    IDE_DOC_PATH     = $$IDE_OUTPUT_PATH/share/doc/qtcreator
+    IDE_BIN_PATH     = $$IDE_OUTPUT_PATH/bin
+    win32: \
+        IDE_LIBEXEC_PATH = $$IDE_OUTPUT_PATH/bin
+    else: \
+        IDE_LIBEXEC_PATH = $$IDE_OUTPUT_PATH/libexec/qtcreator
+    !isEqual(IDE_SOURCE_TREE, $$IDE_OUTPUT_PATH):copydata = 1
+
+    LINK_LIBRARY_PATH = $$IDE_BUILD_TREE/$$IDE_LIBRARY_BASENAME/qtcreator
+    LINK_PLUGIN_PATH  = $$LINK_LIBRARY_PATH/plugins
+
+    INSTALL_LIBRARY_PATH = $$QTC_PREFIX/$$IDE_LIBRARY_BASENAME/qtcreator
+    INSTALL_PLUGIN_PATH  = $$INSTALL_LIBRARY_PATH/plugins
+    win32: \
+        INSTALL_LIBEXEC_PATH = $$QTC_PREFIX/bin
+    else: \
+        INSTALL_LIBEXEC_PATH = $$QTC_PREFIX/libexec/qtcreator
+    INSTALL_DATA_PATH    = $$QTC_PREFIX/share/qtcreator
+    INSTALL_DOC_PATH     = $$QTC_PREFIX/share/doc/qtcreator
+    INSTALL_BIN_PATH     = $$QTC_PREFIX/bin
+    INSTALL_APP_PATH     = $$QTC_PREFIX/bin
+}
+
+gcc:!clang: QMAKE_CXXFLAGS += -Wno-noexcept-type
+
+RELATIVE_PLUGIN_PATH = $$relative_path($$IDE_PLUGIN_PATH, $$IDE_BIN_PATH)
+RELATIVE_LIBEXEC_PATH = $$relative_path($$IDE_LIBEXEC_PATH, $$IDE_BIN_PATH)
+RELATIVE_DATA_PATH = $$relative_path($$IDE_DATA_PATH, $$IDE_BIN_PATH)
+RELATIVE_DOC_PATH = $$relative_path($$IDE_DOC_PATH, $$IDE_BIN_PATH)
+DEFINES += $$shell_quote(RELATIVE_PLUGIN_PATH=\"$$RELATIVE_PLUGIN_PATH\")
+DEFINES += $$shell_quote(RELATIVE_LIBEXEC_PATH=\"$$RELATIVE_LIBEXEC_PATH\")
+DEFINES += $$shell_quote(RELATIVE_DATA_PATH=\"$$RELATIVE_DATA_PATH\")
+DEFINES += $$shell_quote(RELATIVE_DOC_PATH=\"$$RELATIVE_DOC_PATH\")
+
+INCLUDEPATH += \
+    $$IDE_BUILD_TREE/src \ # for <app/app_version.h> in case of actual build directory
+    $$IDE_SOURCE_TREE/src \ # for <app/app_version.h> in case of binary package with dev package
+    $$IDE_SOURCE_TREE/src/libs \
+    $$IDE_SOURCE_TREE/tools
+
+win32:exists($$IDE_SOURCE_TREE/lib/qtcreator) {
+    # for .lib in case of binary package with dev package
+    LIBS *= -L$$IDE_SOURCE_TREE/lib/qtcreator
+    LIBS *= -L$$IDE_SOURCE_TREE/lib/qtcreator/plugins
+}
+
+QTC_PLUGIN_DIRS_FROM_ENVIRONMENT = $$(QTC_PLUGIN_DIRS)
+QTC_PLUGIN_DIRS += $$split(QTC_PLUGIN_DIRS_FROM_ENVIRONMENT, $$QMAKE_DIRLIST_SEP)
+QTC_PLUGIN_DIRS += $$IDE_SOURCE_TREE/src/plugins
+for(dir, QTC_PLUGIN_DIRS) {
+    INCLUDEPATH += $$dir
+}
+
+QTC_LIB_DIRS_FROM_ENVIRONMENT = $$(QTC_LIB_DIRS)
+QTC_LIB_DIRS += $$split(QTC_LIB_DIRS_FROM_ENVIRONMENT, $$QMAKE_DIRLIST_SEP)
+QTC_LIB_DIRS += $$IDE_SOURCE_TREE/src/libs
+QTC_LIB_DIRS += $$IDE_SOURCE_TREE/src/libs/3rdparty
+for(dir, QTC_LIB_DIRS) {
+    INCLUDEPATH += $$dir
+}
+
+CONFIG += \
+    depend_includepath \
+    no_include_pwd
+
+LIBS *= -L$$LINK_LIBRARY_PATH  # Qt Creator libraries
+exists($$IDE_LIBRARY_PATH): LIBS *= -L$$IDE_LIBRARY_PATH  # library path from output path
+# linking against Qt Creator built with CMake
+win32: LIBS *= -L$$IDE_BUILD_TREE/bin
+
+!isEmpty(vcproj) {
+    DEFINES += IDE_LIBRARY_BASENAME=\"$$IDE_LIBRARY_BASENAME\"
+} else {
+    DEFINES += IDE_LIBRARY_BASENAME=\\\"$$IDE_LIBRARY_BASENAME\\\"
+}
+
+DEFINES += \
+    QT_CREATOR \
+    QT_NO_JAVA_STYLE_ITERATORS \
+    QT_NO_CAST_TO_ASCII \
+    QT_RESTRICTED_CAST_FROM_ASCII \
+    QT_DISABLE_DEPRECATED_BEFORE=0x050900 \
+    QT_USE_QSTRINGBUILDER
+
+unix {
+    CONFIG(debug, debug|release):OBJECTS_DIR = $${OUT_PWD}/.obj/debug-shared
+    CONFIG(release, debug|release):OBJECTS_DIR = $${OUT_PWD}/.obj/release-shared
+
+    CONFIG(debug, debug|release):MOC_DIR = $${OUT_PWD}/.moc/debug-shared
+    CONFIG(release, debug|release):MOC_DIR = $${OUT_PWD}/.moc/release-shared
+
+    RCC_DIR = $${OUT_PWD}/.rcc
+    UI_DIR = $${OUT_PWD}/.uic
+}
+
+msvc {
+    #Don't warn about sprintf, fopen etc being 'unsafe'
+    DEFINES += _CRT_SECURE_NO_WARNINGS
+    QMAKE_CXXFLAGS_WARN_ON *= -w44996
+    # Speed up startup time when debugging with cdb
+    QMAKE_LFLAGS_DEBUG += /INCREMENTAL:NO
+}
+
+qt {
+    contains(QT, core): QT += concurrent
+    contains(QT, core): greaterThan(QT_MAJOR_VERSION, 5): QT += core5compat
+    contains(QT, gui): QT += widgets
+}
+
+QBSFILE = $$replace(_PRO_FILE_, \\.pro$, .qbs)
+exists($$QBSFILE):DISTFILES += $$QBSFILE
+DISTFILES += $$_PRO_FILE_PWD_/CMakeLists.txt
+
+!isEmpty(QTC_PLUGIN_DEPENDS) {
+    LIBS *= -L$$IDE_PLUGIN_PATH  # plugin path from output directory
+    LIBS *= -L$$LINK_PLUGIN_PATH  # when output path is different from Qt Creator build directory
+}
+
+# recursively resolve plugin deps
+done_plugins =
+for(ever) {
+    isEmpty(QTC_PLUGIN_DEPENDS): \
+        break()
+    done_plugins += $$QTC_PLUGIN_DEPENDS
+    for(dep, QTC_PLUGIN_DEPENDS) {
+        dependencies_file =
+        for(dir, QTC_PLUGIN_DIRS) {
+            exists($$dir/$$dep/$${dep}_dependencies.pri) {
+                dependencies_file = $$dir/$$dep/$${dep}_dependencies.pri
+                break()
+            }
+        }
+        isEmpty(dependencies_file): \
+            error("Plugin dependency $$dep not found")
+        include($$dependencies_file)
+        LIBS += -l$$qtLibraryName($$QTC_PLUGIN_NAME)
+    }
+    QTC_PLUGIN_DEPENDS = $$unique(QTC_PLUGIN_DEPENDS)
+    QTC_PLUGIN_DEPENDS -= $$unique(done_plugins)
+}
+
+# recursively resolve library deps
+done_libs =
+for(ever) {
+    isEmpty(QTC_LIB_DEPENDS): \
+        break()
+    done_libs += $$QTC_LIB_DEPENDS
+    for(dep, QTC_LIB_DEPENDS) {
+        dependencies_file =
+        for(dir, QTC_LIB_DIRS) {
+            exists($$dir/$$dep/$${dep}_dependencies.pri) {
+                dependencies_file = $$dir/$$dep/$${dep}_dependencies.pri
+                break()
+            }
+        }
+        isEmpty(dependencies_file): \
+            error("Library dependency $$dep not found")
+        include($$dependencies_file)
+        LIBS += -l$$qtLibraryName($$QTC_LIB_NAME)
+    }
+    QTC_LIB_DEPENDS = $$unique(QTC_LIB_DEPENDS)
+    QTC_LIB_DEPENDS -= $$unique(done_libs)
+}
