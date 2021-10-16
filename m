From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] qt6: update packaging-qt6.md
Date: Sat, 16 Oct 2021 14:46:07 +0000
Message-ID: <141883.patch.c575614d1f75@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/c575614d1f7508a61d3ba55d46e05c87f904bc7d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/packaging-qt6.md           | 300 ++++++------------
 1 file changed, 94 insertions(+), 206 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/packaging-qt6.md b/pkgs/development/libraries/qt-6/packaging-qt6.md
index df21b792850c..0655c931ac6e 100644
--- a/pkgs/development/libraries/qt-6/packaging-qt6.md
+++ b/pkgs/development/libraries/qt-6/packaging-qt6.md
@@ -1,269 +1,157 @@
 qt is a huge library,
 so here are some hints to help with packaging of qt6
 
-## splitBuildInstall
+see also
 
-useful to modify post install phases, without recompiling (buildPhase)
+* https://nixos.wiki/wiki/Qt
 
-alternative: impure build + ccache
+## build times
 
-## debugging cmake
+maybe consider remote building ...
 
-```nix
-  cmakeFlags = [ "--trace-expand" ];
-```
+on a slow computer, qt will take days to compile.
 
-this is really verbose. better write a logfile:
+estimates for a 2x2GHz cpu:
 
 ```
-nix-build . -A qt6.qtdeclarative 2>&1 | tee build.log
+15 hours  qtwebengine
+ 2 hours  qtdeclarative
+ 2 hours  qtbase
 ```
 
-example error:
+## configure qt6
 
-```
-CMake Error at /nix/store/km2fxg6swjmk4l5xfs15smj7phmlrd96-qtdeclarative-6.2.2-dev/lib/cmake/Qt6QmlTools/Qt6QmlToolsTargets.cmake:168 (message):
-  The imported target "Qt6::qmldom" references the file
+enable qt6 features, disable qt6 features
 
-     "/nix/store/km2fxg6swjmk4l5xfs15smj7phmlrd96-qtdeclarative-6.2.2-dev/bin/qmldom"
+enabled features should produce a `yes` in the `Configure summary`, for example
 
-  but this file does not exist.  Possible reasons include:
 ```
+Configure summary:
 
-add `cmakeFlags = [ "--trace-expand" ];`
-
-look for `/nix/store/km2fxg6swjmk4l5xfs15smj7phmlrd96-qtdeclarative-6.2.2-dev/bin/qmldom`
+WebEngine Repository Build Options:
+  Build Ninja ............................ no
+  Build Gn ............................... yes
+  Jumbo Build ............................ yes
+  Developer build ........................ no
+...
+```
 
-> ```/nix/store/km2fxg6swjmk4l5xfs15smj7phmlrd96-qtdeclarative-6.2.2-dev/lib/cmake/Qt6QmlTools/Qt6QmlToolsTargets-release.cmake(28):  set_target_properties(Qt6::qmldom PROPERTIES IMPORTED_LOCATION_RELEASE /nix/store/km2fxg6swjmk4l5xfs15smj7phmlrd96-qtdeclarative-6.2.2-dev/bin/qmldom```
+when the summary says `no`,
+either dependencies are missing,
+or the feature is disabled by default.
 
-read `/nix/store/km2fxg6swjmk4l5xfs15smj7phmlrd96-qtdeclarative-6.2.2-dev/lib/cmake/Qt6QmlTools/Qt6QmlToolsTargets-release.cmake`
+qt5 used `configure`. for example `./configure -system-ffmpeg`
 
-line 28:
+qt6 uses cmake, so we need
 
-```cmake
-set_target_properties(Qt6::qmldom PROPERTIES
-  IMPORTED_LOCATION_RELEASE "${_QTDECLARATIVE_NIX_DEV}/bin/qmldom"
-  )
+```nix
+{
+  cmakeFlags = [
+    "-DQT_FEATURE_webengine_system_ffmpeg=ON"
+  ];
+}
 ```
 
-2 solutions:
+to enable `webengine-system-ffmpeg` in `qtwebengine-everywhere-src-6.2.2/configure.cmake`
 
-1. move `/bin/qmldom` to qtdeclarative.dev
-  * this is the correct solution, because `out` should have only `/lib/*.so` files
-2. patch `Qt6QmlToolsTargets-release.cmake` to point to `${_QTDECLARATIVE_NIX_OUT}/bin/qmldom`
-  * see `postFixup` phase in `modules/qtdeclarative.nix`
-  * regex: ```s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_DEV}\/bin/g;"```
-
-solution 2 works, because currently, qmldom is in
-
-```
-$ find /nix/store/*-qtdeclarative-6.2.2*/ -path '*/bin/qmldom'
-/nix/store/qaq67vr1lc351rvxipgn9vswqlbhv0id-qtdeclarative-6.2.2/bin/qmldom
+```cmake
+qt_feature("webengine-system-ffmpeg" PRIVATE
+    LABEL "ffmpeg"
+    AUTODETECT FALSE
+    CONDITION FFMPEG_FOUND AND QT_FEATURE_webengine_system_opus AND QT_FEATURE_webengine_system_libwebp
+)
 ```
 
-i cannot remember why its not in the `dev` output ...
-i guess that produced a cycle error
-= circular dependency `out -> dev -> out`,
-because of buggy library paths, see `ldd *.so`
-
-get source of `Qt6QmlToolsTargets-release.cmake`:
+list all features as cmake flags
 
 ```sh
-ls /nix/store/*-qtdeclarative-*6.2.2*tar.xz
-# /nix/store/3nnql1pp9gxrnir5i1jrbx1mims6ppy0-qtdeclarative-everywhere-src-6.2.2.tar.xz
-
 cd $(mktemp -d)
 
-tar xf /nix/store/*-qtdeclarative-*6.2.2*tar.xz
-
-find . -name Qt6QmlToolsTargets-release.cmake
-# no match -> file is generated on build
-
-# look in cached buildPhase
-ls /nix/store/*-qtdeclarative-*6.2.2/qtdeclarative-everywhere-src-6.2.2/
-# ...
+tar xf /nix/store/*-qtbase-everywhere-src-6.2.2.tar.xz
 
-find /nix/store/*-qtdeclarative-*6.2.2/qtdeclarative-everywhere-src-6.2.2/ -name Qt6QmlToolsTargets-release.cmake
-# /nix/store/j9sj7l4f83afjq8cag7202rwk4pmhav9-qtdeclarative-6.2.2/qtdeclarative-everywhere-src-6.2.2/build/CMakeFiles/Export/lib/cmake/Qt6QmlTools/Qt6QmlToolsTargets-release.cmake
-```
-
-line 28:
-
-```
-set_target_properties(Qt6::qmldom PROPERTIES
-  IMPORTED_LOCATION_RELEASE "${_IMPORT_PREFIX}/bin/qmldom"
-  )
-```
-
-prototyping the perl regex:
+find . -name configure.cmake | xargs cat \
+  | grep ^qt_feature | cut -d'"' -f2 \
+  | sed 's/-/_/g; s/^.*$/    "-DQT_FEATURE_&=ON"/' \
+  | sort | uniq | tee all-features.txt
 
+cat all-features.txt | grep -i sqlite
+    "-DQT_FEATURE_sql_sqlite=ON"
+    "-DQT_FEATURE_system_sqlite=ON"
 ```
-i='IMPORTED_LOCATION_RELEASE "${_IMPORT_PREFIX}/bin/qmldom"'
-echo "$i" | perl -00 -p -e
-```
-
-escape hell:
-
-```
-nix string: escape $ -> ''$
-''"s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_DEV}\/bin/g;"''
 
-bash string: moduleNAME=QTDECLARATIVE
-"s/\\\${_IMPORT_PREFIX}\/(\.\/)?bin/\\\${_${moduleNAME}_NIX_DEV}\/bin/g;"
+## system libraries
 
-perl regex:
-s/\${_IMPORT_PREFIX}\/(\.\/)?bin/\${_QTDECLARATIVE_NIX_DEV}\/bin/g;
-```
+builds should use "system" versions of libraries where possible,
+to reduce build time (and disk space).
 
-in this case, we only must change the nix string, from NIX_DEV to NIX_OUT:
+otherwise, the libraries are compiled from source,
+and statically linked into qt.
 
-```diff
--''"s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_DEV}\/bin/g;"''
-+''"s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_OUT}\/bin/g;"''
-```
-
-with `splitBuildInstall`,
-the rebuild of qtdeclarative takes only about 2 minutes,
-compared to 150 minutes for a full rebuild (dual core cpu)
-
-## Failed to find Qt component "Quick"
-
-QtQuick is provided by qtdeclarative
-
-```
--- Could NOT find Qt6Quick (missing: Qt6Quick_DIR)
-CMake Warning at /nix/store/r9ix52qw20ag8r6ym1zdfsybk4wqwdz8-qtbase-6.2.2-dev/lib/cmake/Qt6/Qt6Config.cmake:225 (message):
-  Failed to find Qt component "Quick".
-
-  Expected Config file at
-  "/nix/store/r9ix52qw20ag8r6ym1zdfsybk4wqwdz8-qtbase-6.2.2-dev/lib/cmake/Qt6Quick/Qt6QuickConfig.cmake"
-  does NOT exist
-```
-
-the requested cmake file is in package qtdeclarative:
+## splitBuildInstall
 
-```
-$ find '/nix/store/'*-qtdeclarative-6.2.2* -path '*''/lib/cmake/Qt6Quick/Qt6QuickConfig.cmake'
-/nix/store/km2fxg6swjmk4l5xfs15smj7phmlrd96-qtdeclarative-6.2.2-dev/lib/cmake/Qt6Quick/Qt6QuickConfig.cmake
-```
+useful to modify post install phases, without recompiling (buildPhase)
 
-solution:
+problem: not working with ninja, requires cmake.
+ninja makes it much harder to patch build files between buildPhase and installPhase.
 
-```nix
-  preConfigure = ''
-    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtdeclarative.dev}"
-  '';
-```
+alternative: impure build + ccache
 
-this is needed for:
+works for:
 
+* qtbase
 * qtdeclarative
-* qtsvg
-* qt5compat
-* qtwebsockets
-* ...
 
-example: `pkgs/applications/graphics/qimgv/default.nix`
+## debugging cmake
 
 ```nix
-  preConfigure = ''
-    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtsvg.dev}:${qt5compat.dev}"
-  '';
+  cmakeFlags = [ "--trace-expand" ];
 ```
 
-ideally, this env var should be set by qt hooks in `pkgs/development/libraries/qt-6/hooks/`
-
-this variable is used by qt's cmake files, see:
+this is really verbose. better write a logfile:
 
 ```
-find /nix/store/*-qtbase-6.2.2* -name '*.cmake' -exec grep -Hn -C2 -F 'QT_ADDITIONAL_PACKAGES_PREFIX_PATH' '{}' \;
+nix-build . -A qt6.qtdeclarative 2>&1 | tee build.log
 ```
 
-examples:
-
-* pkgs/applications/graphics/qimgv/default.nix
-* pkgs/development/libraries/qt-6/modules/qtwebengine.nix
-
-## dependency WrapOpenGL could not be found
-
-full error:
-
-```
-Qt6Gui could not be found because dependency WrapOpenGL could not be found.
-```
+## splitBuildInstall
 
-add dependencies:
+useful to fix a broken `installPhase` or `fixupPhase`.
 
-```nix
-{ qtModule
-, qtbase
+with `qtModule`'s `splitBuildInstall`,
+the "rebuild" of qtdeclarative takes only about 2 minutes,
+compared to 150 minutes for a full rebuild (2x2GHz cpu).
 
-# add this:
-, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
-# TODO should be inherited from qtbase
+when the `buildPhase` is done,
+its result is cached.
 
-}:
-```
+as long we modify only the `splitBuildInstall` attriute,
+the cached `buildPhase` stays valid.
 
-and
+to enable `splitBuildInstall`,
+modify the `qtModule` call:
 
 ```nix
-  buildInputs = [
-    wayland pkg-config xlibsWrapper libdrm
-
-    # add this:
-    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite
-
-  ];
-```
-
-ideally, these dependencies should be propagated by qtbase
-
-examples
-
-* pkgs/development/libraries/qt-6/modules/qtwayland.nix
-
-## failed to produce output path
-
-full error:
-
-```
-FIXME warning: qt module has no plugins but "bin" output
-todo: in qtModule for qtwebchannel-6.2.2, remove:
-  outputs = [ "out" "dev" "bin" ];
-verify that all _IMPORT_PREFIX are replaced ...
-verify that all _IMPORT_PREFIX are replaced done
-error: builder for '/nix/store/yrnkch6cfhq29zvjklhz2fv3jbicr5nh-qtwebchannel-6.2.2.drv' failed to produce output path for output 'bin'
-```
-
-solution: remove `bin` from outputs in qt-6/modules/qtwebchannel.nix
-
-```diff
--  outputs = [ "out" "dev" "bin" ];
-+  outputs = [ "out" "dev" ];
-```
-
-## optional packages have not been found
-
-when cmake cannot find dependencies
-
-example: `qt-6/modules/qtwebsockets.nix`
-
-```
--- The following OPTIONAL packages have not been found:
-
- * Vulkan
- * PkgConfig
- * Qt6QmlCompilerPlus
+qtModule {
+  pname = "some-module";
+  #splitBuildInstall = {}; # minimal version
+  splitBuildInstall = {
+    postFixup = ''
+      # copy-paste postFixup from qtModule
+      # fix the postFixup phase
+      # add fixes to the qtModule's postFixup
+    # ...
+    '';
+  };
+  postFixup = ''
+    # add this when splitBuildInstall is working
+    # ...
+  '';
+}
 ```
 
-ideally, most of the optional dependencies should be provided
-
-for example `PkgConfig` -> add `pkg-config`.
-pkg-config is used to find dependencies, but is usually not needed by qt6
-
-`Vulkan` is for 3D vector graphics ("3d svg").
-missing vulkan is fine, because `WrapVulkanHeaders` is found.
+## Failed to find Qt component "Quick"
 
-`Qt6QmlCompilerPlus`? no idea, but sounds important.
+fixed by adding `qtdeclarative` to `qtInputs` or `propagatedBuildInputs`.
 
+`qtModule`'s `setupHook` will add `qtdeclarative` to `QT_ADDITIONAL_PACKAGES_PREFIX_PATH`,
+so that cmake can find `qtdeclarative`'s `$dev/lib/cmake`
