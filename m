From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Sun, 15 Jan 2023 11:21:12 +0000
Message-ID: <189504.c1383123833@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1383123833
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did some stabbing at qtcreator 9.0.1 in https://github.com/milahu/nixpkgs/tree/qtcreator-8.0.1-debug
```console
$ qtcreator
Warning: No themes found in installation:  "/share/qtcreator/themes"
Failed to load core: Plugin initialization failed: No themes found in installation.
```
```
/nix/store/88wqa2pardf08hlg0i4ayhka9rznzvm3-qtcreator-9.0.1/bin/qtcreator
qt.core.plugin.loader: In /nix/store/50jxrdi9hslmwph80drcvaw1q0ghnm96-qtwayland-5.15.7-bin/lib/qt-5.15.7/plugins/platforms/libqwayland-generic.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
qt.core.plugin.loader: In /nix/store/50jxrdi9hslmwph80drcvaw1q0ghnm96-qtwayland-5.15.7-bin/lib/qt-5.15.7/plugins/platforms/libqwayland-xcomposite-egl.so:
  Plugin uses incompatible Qt library (5.15.0) [release]
...
Warning: No themes found in installation:  "/share/qtcreator/themes"
SOFT ASSERT [09:25:44.102]: "d" in /build/qt-creator-opensource-src-9.0.1/src/plugins/qmlprojectmanager/qmlprojectplugin.cpp:103
SOFT ASSERT [09:25:44.106]: "d" in /build/qt-creator-opensource-src-9.0.1/src/plugins/vcsbase/vcsplugin.cpp:53
SOFT ASSERT [09:25:44.108]: "dd" in /build/qt-creator-opensource-src-9.0.1/src/plugins/projectexplorer/projectexplorer.cpp:791
Failed to load core: Plugin initialization failed: No themes found in installation.
```
unset QT_PLUGIN_PATH to reduce noise
```
QT_PLUGIN_PATH= /nix/store/88wqa2pardf08hlg0i4ayhka9rznzvm3-qtcreator-9.0.1/bin/qtcreator
Warning: No themes found in installation:  "/share/qtcreator/themes"
SOFT ASSERT [09:12:29.319]: "d" in /build/qt-creator-opensource-src-9.0.1/src/plugins/qmlprojectmanager/qmlprojectplugin.cpp:103
SOFT ASSERT [09:12:29.321]: "d" in /build/qt-creator-opensource-src-9.0.1/src/plugins/vcsbase/vcsplugin.cpp:53
SOFT ASSERT [09:12:29.322]: "dd" in /build/qt-creator-opensource-src-9.0.1/src/plugins/projectexplorer/projectexplorer.cpp:791
Failed to load core: Plugin initialization failed: No themes found in installation.
```
> Warning: No themes found in installation:  "/share/qtcreator/themes"

should be

> /nix/store/88wqa2pardf08hlg0i4ayhka9rznzvm3-qtcreator-9.0.1/share/qtcreator/themes

[qtcreator/src/plugins/coreplugin/themechooser.cpp](https://code.qt.io/cgit/qt-creator/qt-creator.git/tree/src/plugins/coreplugin/themechooser.cpp#n188)
```cc
#include "icore.h"
// ...
QList<ThemeEntry> ThemeEntry::availableThemes()
{
    QList<ThemeEntry> themes;

    static const FilePath installThemeDir = ICore::resourcePath("themes");
    static const FilePath userThemeDir = ICore::userResourcePath("themes");
    addThemesFromPath(installThemeDir.toString(), &themes);
    if (themes.isEmpty())
        qWarning() << "Warning: No themes found in installation: "
                   << installThemeDir.toUserOutput();
```
so `installThemeDir` is wrong

[qtcreator/src/plugins/coreplugin/icore.cpp](https://code.qt.io/cgit/qt-creator/qt-creator.git/tree/src/plugins/coreplugin/icore.cpp#n422)
```cc
FilePath ICore::resourcePath(const QString &rel)
{
    return FilePath::fromString(
               QDir::cleanPath(QCoreApplication::applicationDirPath() + '/' + RELATIVE_DATA_PATH))
           / rel;
}
```
debug ...
```
ICore::resourcePath: QCoreApplication::applicationDirPath() =  "/nix/store/6mdgsacs3balbcdxxg6pjckf5y2wypjf-qtcreator-9.0.1/bin"
ICore::resourcePath: QDir::cleanPath(QCoreApplication::applicationDirPath()) =  "/nix/store/6mdgsacs3balbcdxxg6pjckf5y2wypjf-qtcreator-9.0.1/bin"
ICore::resourcePath: RELATIVE_DATA_PATH =  ../../../../share/qtcreator
ICore::resourcePath: rel =  "themes"
```
so `RELATIVE_DATA_PATH` is wrong
```
grep -r RELATIVE_DATA_PATH
qbs/modules/qtc/qtc.qbs:        'RELATIVE_DATA_PATH="' + FileInfo.relativePath('/' + ide_bin_path,
cmake/QtCreatorAPI.cmake:file(RELATIVE_PATH RELATIVE_DATA_PATH "/${IDE_BIN_PATH}" "/${IDE_DATA_PATH}")
cmake/QtCreatorAPI.cmake:  RELATIVE_DATA_PATH="${RELATIVE_DATA_PATH}"
qtcreator.pri:RELATIVE_DATA_PATH = $$relative_path($$IDE_DATA_PATH, $$IDE_BIN_PATH)
qtcreator.pri:DEFINES += $$shell_quote(RELATIVE_DATA_PATH=\"$$RELATIVE_DATA_PATH\")
```
[qtcreator/qbs/modules/qtc/qtc.qbs](https://code.qt.io/cgit/qt-creator/qt-creator.git/tree/qbs/modules/qtc/qtc.qbs)
```
        'RELATIVE_DATA_PATH="' + FileInfo.relativePath('/' + ide_bin_path,
                                                       '/' + ide_data_path) + '"',
```
so `IDE_BIN_PATH` or `IDE_DATA_PATH` is wrong

which file is the source of truth?

- `qbs/modules/qtc/qtc.qbs`
- `cmake/QtCreatorAPI.cmake`
- `qtcreator.pri`

&rarr; `cmake/QtCreatorAPI.cmake`

debug ...
```
QtCreatorAPIInternal.cmake: CMAKE_INSTALL_BINDIR=/nix/store/r25hz4hxbvmpbx08mjrijwgzizas1f26-qtcreator-9.0.1/bin
QtCreatorAPIInternal.cmake: CMAKE_INSTALL_LIBDIR=/nix/store/r25hz4hxbvmpbx08mjrijwgzizas1f26-qtcreator-9.0.1/lib
QtCreatorAPIInternal.cmake: CMAKE_INSTALL_LIBEXECDIR=/nix/store/r25hz4hxbvmpbx08mjrijwgzizas1f26-qtcreator-9.0.1/libexec
QtCreatorAPIInternal.cmake: CMAKE_INSTALL_DATAROOTDIR=share
```
so `CMAKE_INSTALL_DATAROOTDIR` is wrong, should be absolute path

https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html

so this is a bug in nixpkgs cmake

nixpkgs/pkgs/development/tools/build-managers/cmake/setup-hook.sh
```sh
    # This ensures correct paths with multiple output derivations
    # It requires the project to use variables from GNUInstallDirs module
    # https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html
    cmakeFlags="-DCMAKE_INSTALL_BINDIR=${!outputBin}/bin $cmakeFlags"
    cmakeFlags="-DCMAKE_INSTALL_SBINDIR=${!outputBin}/sbin $cmakeFlags"
    cmakeFlags="-DCMAKE_INSTALL_INCLUDEDIR=${!outputInclude}/include $cmakeFlags"
    cmakeFlags="-DCMAKE_INSTALL_OLDINCLUDEDIR=${!outputInclude}/include $cmakeFlags"
    cmakeFlags="-DCMAKE_INSTALL_MANDIR=${!outputMan}/share/man $cmakeFlags"
    cmakeFlags="-DCMAKE_INSTALL_INFODIR=${!outputInfo}/share/info $cmakeFlags"
    cmakeFlags="-DCMAKE_INSTALL_DOCDIR=${!outputDoc}/share/doc/${shareDocName} $cmakeFlags"
    cmakeFlags="-DCMAKE_INSTALL_LIBDIR=${!outputLib}/lib $cmakeFlags"
    cmakeFlags="-DCMAKE_INSTALL_LIBEXECDIR=${!outputLib}/libexec $cmakeFlags"
    cmakeFlags="-DCMAKE_INSTALL_LOCALEDIR=${!outputLib}/share/locale $cmakeFlags"
```
&rarr; `CMAKE_INSTALL_DATAROOTDIR` is not set

quickfix ...
```
pkgs/games/warzone2100/default.nix:    # WZ_DATADIR is based on CMAKE_INSTALL_DATAROOTDIR, so we set that.
pkgs/games/warzone2100/default.nix:    "-DCMAKE_INSTALL_DATAROOTDIR=${placeholder "out"}/share"
```
```nix
{
  cmakeFlags = [
    # workaround for missing CMAKE_INSTALL_DATAROOTDIR
    # in pkgs/development/tools/build-managers/cmake/setup-hook.sh
    "-DCMAKE_INSTALL_DATAROOTDIR=${placeholder "out"}/share"
  ];
```
success! looks ugly but works. should use dark theme. should scale fonts

![qtcreator-9 0 1-hello](https://user-images.githubusercontent.com/12958815/212534003-594fb372-5700-4cfc-abc2-896ff0dba754.jpg)

create project &rarr; kit selection &rarr; no suitable kits found

![qtcreator-9 0 1-create-project-no-suitable-kits-found](https://user-images.githubusercontent.com/12958815/212534120-bdbea688-d417-4a12-bd6d-aa64b72322d0.jpg)

preferences &rarr; kits &rarr; desktop

![qtcreator-9 0 1-preferences-kits-desktop-cmake-debugger-missing](https://user-images.githubusercontent.com/12958815/212534542-7becfe23-9901-4adb-97b7-0a8639129e63.jpg)

TODO

- [x] find gcc compiler
- [x] find gdb debugger
- [ ] find clang compiler

configure summary
```
-- The following packages have been found:

 * Qt6CoreTools (required version >= 6.4.1)
 * Qt6Core (required version >= 6.2.0)
 * Qt6Concurrent
 * OpenGL
 * PkgConfig
 * XKB (required version >= 0.5.0), XKB API common to servers and clients., <http://xkbcommon.org>
 * Vulkan
 * Qt6GuiTools (required version >= 6.4.1)
 * Qt6DBusTools (required version >= 6.4.1)
 * Qt6Gui
 * Qt6Network
 * Qt6WidgetsTools (required version >= 6.4.1)
 * Qt6PrintSupport
 * Qt6QmlTools (required version >= 6.4.1)
 * Qt6Qml
 * Qt6Sql
 * Qt6Xml
 * Qt6Core5Compat
 * WrapVulkanHeaders
 * Qt6Quick
 * Qt6QuickWidgets
 * Qt6Test
 * yaml-cpp, using internal src/libs/3rdparty/yaml-cpp
 * Qt6ShaderToolsTools (required version >= 6.4.1)
 * Qt6ShaderTools
 * Googletest, Google Testing and Mocking Framework, <https://github.com/google/googletest>
 * Threads
 * Qt6
 * Qt5
 * Python3

-- The following packages have not been found:

 * Qt6QmlCompilerPlusPrivate
 * Qt6LinguistTools
 * Qt6DesignerComponentsPrivate
 * Qt6Designer
 * Qt6DesignerComponents
 * Qt6Help
 * Qt6SerialPort
 * Qt6Svg
 * Qt6Tools
 * Clang
 * litehtml
 * Qt6SvgWidgets
 * Qt6WebEngineWidgets
 * Qt6Quick3D
 * Qt6Quick3DAssetImport
 * Qt6Quick3DParticles
 * Qt6Quick3DAssetUtils
 * Qt6QuickTimeline
 * elfutils, a collection of utilities and libraries to read, create and modify ELF binary files, <https://sourceware.org/elfutils/>

-- The following features have been enabled:

 * Library 3rd_cplusplus
 * Library KSyntaxHighlighting
 * Library AdvancedDockingSystem
 * Library Aggregation
 * Library ExtensionSystem
 * Library Utils
 * Library LanguageUtils
 * Library CPlusPlus
 * Library Modeling
 * Library QmlJS
 * Library QmlDebug
 * Library QmlEditorWidgets
 * Library GLSL
 * Library LanguageServerProtocol
 * Library SqliteC, with CONDITION Qt5_VERSION VERSION_GREATER_EQUAL 6.2.0
 * Library Sqlite, with CONDITION Qt5_VERSION VERSION_GREATER_EQUAL 6.2.0
 * Library Tracing, with CONDITION TARGET Qt6::ShaderTools AND TARGET Qt5::Quick
 * Library ProParser
 * Plugin Core
 * Plugin TextEditor
 * Plugin HelloWorld
 * Plugin ImageViewer
 * Plugin Marketplace
 * Plugin UpdateInfo
 * Plugin Welcome
 * Plugin BinEditor
 * Plugin CodePaster
 * Plugin DiffEditor
 * Plugin EmacsKeys
 * Plugin Macros
 * Plugin ProjectExplorer
 * Plugin SilverSearcher
 * Plugin Bookmarks
 * Plugin CppEditor
 * Plugin ResourceEditor
 * Plugin Nim
 * Plugin Conan
 * Plugin ClassView
 * Plugin GLSLEditor
 * Plugin ModelEditor
 * Plugin QtSupport
 * Plugin Todo
 * Plugin VcsBase
 * Plugin Bazaar
 * Plugin Beautifier
 * Plugin ClearCase
 * Plugin CVS
 * Plugin Docker
 * Plugin FakeVim
 * Plugin GenericProjectManager
 * Plugin Git
 * Plugin Mercurial
 * Plugin MesonProjectManager
 * Plugin Perforce
 * Plugin QmakeProjectManager
 * Plugin QmlJSTools
 * Plugin QmlProjectManager, with CONDITION TARGET Qt5::QuickWidgets
 * Plugin ScxmlEditor
 * Plugin Subversion
 * Plugin CompilationDatabaseProjectManager
 * Plugin LanguageClient
 * Plugin CMakeProjectManager
 * Plugin Debugger
 * Plugin Coco
 * Plugin GitLab
 * Plugin Android
 * Plugin AutoTest
 * Plugin AutotoolsProjectManager
 * Plugin BareMetal
 * Plugin ClangCodeModel
 * Library yaml-cpp
 * Plugin ClangTools, with CONDITION TARGET yaml-cpp
 * Plugin Cppcheck
 * Plugin IncrediBuild
 * Plugin Ios
 * Plugin Python
 * Plugin QmlJSEditor
 * Plugin QmlPreview, with CONDITION TARGET QmlProjectManager
 * Plugin QmlProfiler, with CONDITION TARGET Tracing AND TARGET Qt6::ShaderTools
 * Plugin RemoteLinux
 * Plugin Valgrind
 * Plugin PerfProfiler, with CONDITION TARGET Tracing
 * Plugin QbsProjectManager
 * Plugin CtfVisualizer, with CONDITION TARGET Tracing
 * Plugin Squish
 * Plugin Boot2Qt
 * Plugin Qnx
 * Plugin WebAssembly
 * Plugin McuSupport
 * Library qml2puppet_static
 * Library sdktoolLib

-- The following features have been disabled:

 * Build documentation
 * Build online documentation
 * Build tests
 * Build with sanitize, SANITIZE_FLAGS=''
 * Build with Crashpad
 * Library Nanotrace
 * Build Qbs
 * Plugin SerialTerminal, with CONDITION TARGET Qt5::SerialPort
 * Plugin Help, with CONDITION TARGET Qt5::Help
 * Plugin ClangFormat, with CONDITION TARGET clangFormat AND LLVM_PACKAGE_VERSION VERSION_GREATER_EQUAL 10.0.0 AND ( QTC_CLANG_BUILDMODE_MATC>
 * Plugin Designer, with CONDITION TARGET Qt5::DesignerComponents AND TARGET Qt5::Designer
 * ProjectStorage
 * Build with QmlDom
 * Plugin QmlDesigner, with CONDITION Qt5_VERSION VERSION_GREATER_EQUAL 6.2.0 AND TARGET Qt5::QuickWidgets AND TARGET Qt5::Svg
 * Plugin assetexporterplugin, with CONDITION TARGET QmlDesigner
 * Plugin componentsplugin, with CONDITION TARGET QmlDesigner
 * Plugin qmlpreviewplugin, with CONDITION TARGET QmlDesigner
 * Plugin qtquickplugin, with CONDITION TARGET QmlDesigner
 * Plugin StudioPlugin, with CONDITION TARGET QmlDesigner
 * Plugin StudioWelcome, with CONDITION TARGET Qt5::QuickWidgets AND TARGET QmlDesigner
 * Qt Quick 3D support, with CONDITION TARGET Qt5::Quick3D
 * Qt Quick 3D asset import, with CONDITION TARGET Qt5::Quick3DAssetImport
 * Qt Quick 3D particles, with CONDITION TARGET Qt5::Quick3DParticles
 * Qt Quick 3D asset utils, with CONDITION TARGET Qt5::Quick3DAssetUtils
 * multilanguage-support in qml2puppet, with CONDITION TARGET QtCreator::multilanguage-support
 * Include developer documentation
```
