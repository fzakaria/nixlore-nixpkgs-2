From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] qt6: fix _IMPORT_PREFIX paths in cmake files
Date: Sat, 16 Oct 2021 14:44:55 +0000
Message-ID: <141883.patch.9843c7b44e39@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/9843c7b44e399a50fc35980a90b3b8b08333bc59
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtbase.nix         | 128 +++++++++++++++++-
 1 file changed, 123 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index d1c0569ee90f..30568517871d 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -374,8 +374,19 @@ qtbaseDrv = stdenv.mkDerivation rec {
     "-make libs"
     "-make tools"
     # TODO maybe remove examples + tests
+    # FIXME? write examples + tests to qtbase-everywhere-src-6.2.0/build/
+    # currently in
+    # qtbase-everywhere-src-6.2.0/examples
+    # qtbase-everywhere-src-6.2.0/tests
     "-make examples"
     "-make tests"
+    /*
+    FIXME tests are not working / missing
+    qtbase-everywhere-src-6.2.0/build/CMakeCache.txt
+    FEATURE_itemmodeltester:BOOL=ON
+    FEATURE_testlib:BOOL=ON
+    QT_BUILD_TESTS_BY_DEFAULT:BOOL=ON
+    */
     ''-${lib.optionalString (!buildExamples) "no"}make examples''
     ''-${lib.optionalString (!buildTests) "no"}make tests''
   ] ++ (
@@ -674,7 +685,7 @@ qtbaseDrv = stdenv.mkDerivation rec {
 in
 
 if !splitBuildInstall then qtbaseDrv
-else stdenv.mkDerivation {
+else (qtbaseDrv // stdenv.mkDerivation {
   buildInputs = [ qtbaseDrv ];
   nativeBuildInputs = qtbaseDrv.nativeBuildInputs;
   inherit (qtbaseDrv) preHook fix_qt_builtin_paths fix_qt_module_paths; # fixQtModulePaths fixQtBuiltinPaths moveQtDevTools
@@ -688,6 +699,8 @@ else stdenv.mkDerivation {
     echo "installing from cached build ${qtbaseDrv}"
 
     # this takes about 30 seconds for qtbase. we must copy to get write access
+    # TODO microoptimization: manual copy-on-write:
+    # hardlink most files, only copy those files that we must modify
     echo "copying cached build files ..."
     t1=$(date +%s)
     cp -rap ${qtbaseDrv}/qtbase-everywhere-src-6.2.0 /build/
@@ -718,16 +731,15 @@ else stdenv.mkDerivation {
         echo "fatal error: no such file: $f"
         exit 1
       fi
-      if [ -n "$(
+      if [ -z "$(
         sed -i -E "s,$nixStoreEscaped$outHash,/nix/store/$outHashNew,g w /dev/stdout" "$f" | tr -d '\0'
         sed -i -E "s,$nixStoreEscaped$binHash,/nix/store/$binHashNew,g w /dev/stdout" "$f" | tr -d '\0'
         sed -i -E "s,$nixStoreEscaped$devHash,/nix/store/$devHashNew,g w /dev/stdout" "$f" | tr -d '\0'
       )" ]
       then
-        echo "replaced $(echo "$sedOutput" | wc -l | cut -d' ' -f1) paths in $f"
-      else
         echo "fatal error: no paths replaced in $f"
         exit 1
+      #else echo "replaced $(echo "$sedOutput" | wc -l | cut -d' ' -f1) paths in $f"
       fi
     done
     )
@@ -905,9 +917,115 @@ else stdenv.mkDerivation {
     mkdir -v -p $bin/lib/qt-${version}
     cp -r plugins $bin/lib/qt-${version}
 
+    echo "pwd = $(pwd)"
+    echo "ls:"; ls; echo ":ls"
+    echo "running tests ..."
+    cd /build/qtbase-everywhere-src-6.2.0/build
+    echo "running tests: make test"; make test
+    # FIXME No tests were found!!!
+    echo "running tests done"
+
+    echo "copying $out/libexec to $dev/libexec"
+    # ... as required by other qt modules
+    # CMake Error at /nix/store/q2v1i8hryv43fw9rb4cvd1aqli9idkwz-qtbase-6.2.0-dev/lib/cmake/Qt6CoreTools/Qt6CoreToolsTargets.cmake:148 (message):
+    # The imported target "Qt6::moc" references the file
+    # "/nix/store/q2v1i8hryv43fw9rb4cvd1aqli9idkwz-qtbase-6.2.0-dev/./libexec/moc"
+    # but this file does not exist.
+    #
+    # qt5: no moc
+    # find /nix/store/*-qt*-5.14.2/ -name moc
+    cp -r $out/libexec $dev/
+    # cmake files require libexec/moc from both $out and $dev ...
+    # TODO ideally patch the cmake files to use only $dev, assuming that these are development tools
+
+    # FIXME ...
+    # CMake Error at /nix/store/idjvx01d2nalglfzbv0dycirpa9p3cql-qtbase-6.2.0-dev/lib/cmake/Qt6Core/Qt6CoreTargets.cmake:104 (message):
+    # The imported target "Qt6::Core" references the file
+    # "/nix/store/idjvx01d2nalglfzbv0dycirpa9p3cql-qtbase-6.2.0-dev/lib/libQt6Core.so.6.2.0"
+    # but this file does not exist.
+    #
+    # qt5:
+    # nix-locate lib/libQt5Core.so.5.14.2
+    # libsForQt514.qt5.qtbase.out                   5,877,576 x /nix/store/r9dhw881gg1ql16m90w8lad57wyvbqbw-qtbase-5.14.2/lib/libQt5Core.so.5.14.2
+    # libsForQt514.full.out                                 0 s /nix/store/jxhqm8c8gbmn5rkx377vdvajq8xjg271-qt-full-5.14.2/lib/libQt5Core.so.5.14.2
+    #
+    # -> Qt6::Core should be searched in $out, not in $dev
+
+    echo "patching qtbase output paths in cmake files ..."
+    (
+    cd $dev/lib/cmake
+    outEscaped=$(echo $out | sed 's,/,\\/,g')
+    devEscaped=$(echo $dev | sed 's,/,\\/,g')
+    binEscaped=$(echo $bin | sed 's,/,\\/,g')
+
+    perlRegex='s/^# Compute the installation prefix relative to this file\..*?set\(_IMPORT_PREFIX ""\)\nendif\(\)/# NixOS was here\nset(_QTBASE_NIX_OUT "'"$outEscaped"'")\nset(_QTBASE_NIX_DEV "'"$devEscaped"'")\nset(_QTBASE_NIX_BIN "'"$binEscaped"'")/s;'
+    perlRegex+='s/\''${_IMPORT_PREFIX}\/(\.\/)?include/\''${_QTBASE_NIX_DEV}\/include/g;'
+    perlRegex+='s/\''${_IMPORT_PREFIX}\/(\.\/)?libexec/\''${_QTBASE_NIX_DEV}\/libexec/g;' # both in $dev and $out, should be only in $dev, maybe
+    perlRegex+='s/\''${_IMPORT_PREFIX}\/(\.\/)?lib/\''${_QTBASE_NIX_OUT}\/lib/g;' # must come after libexec
+    perlRegex+='s/\''${_IMPORT_PREFIX}\/(\.\/)?plugins/\''${_QTBASE_NIX_BIN}\/lib\/qt-${version}\/plugins/g;'
+    perlRegex+='s/\''${_IMPORT_PREFIX}\/(\.\/)?bin/\''${_QTBASE_NIX_DEV}\/bin/g;'
+    perlRegex+='s/\''${_IMPORT_PREFIX}\/(\.\/)?mkspecs/\''${_QTBASE_NIX_OUT}\/mkspecs/g;' # should be in $dev, maybe
+    perlRegex+='s/set\(_IMPORT_PREFIX\)/set(_QTBASE_NIX_OUT)\nset(_QTBASE_NIX_DEV)\nset(_QTBASE_NIX_BIN)/g;'
+
+    # TODO restore? find "_IMPORT_PREFIX" we must replace:
+    #perlRegex+='s/\''${_IMPORT_PREFIX}/\''${_QTBASE_NIX_OUT}/g;'
+
+    echo "debug: perlRegex = $perlRegex"
+    find . -name '*.cmake' -exec perl -00 -p -i -e "$perlRegex" '{}' \;
+    echo "rc of find = $?" # zero when perl returns nonzero?
+    # FIXME catch errors from perl
+    echo "patching qtbase output paths in cmake files done"
+
+    echo "verify that all _IMPORT_PREFIX are replaced ..."
+    matches="$(find . -name '*.cmake' -exec grep -HnF _IMPORT_PREFIX '{}' \;)"
+    if [ -n "$matches" ]; then
+      echo "fatal: _IMPORT_PREFIX was not replaced in:"
+      echo "$matches"
+      exit 1
+    fi
+    echo "verify that all _IMPORT_PREFIX are replaced done"
+    )
+
+    echo "cached build: qtbaseDrv = ${qtbaseDrv}"
+
     echo "out = $out"
     echo "bin = $bin"
     echo "dev = $dev"
   '';
 
-}
+/*
+
+latest output paths
+cached build: qtbaseDrv = /nix/store/6kzvlblkjj8dii3yivdnsl21rrqxwj2c-qtbase-6.2.0
+#out = /nix/store/al1dbwbprm5mrmpa9z8fbfkx9nshiah5-qtbase-6.2.0
+ out = /nix/store/12h9m18mvzhvcsh57h58ysjayikis3yw-qtbase-6.2.0
+ bin = /nix/store/v5l20vmiikp18asfs45bjxqnzaif0ygd-qtbase-6.2.0-bin
+ dev = /nix/store/klkjkrq1livbw8yzfyy7blv4zcyfqrv0-qtbase-6.2.0-dev
+
+
+nix-locate lib/libQt5Core.so.5.14.2
+libsForQt514.qt5.qtbase.out                   5,877,576 x /nix/store/r9dhw881gg1ql16m90w8lad57wyvbqbw-qtbase-5.14.2/lib/libQt5Core.so.5.14.2
+libsForQt514.full.out                                 0 s /nix/store/jxhqm8c8gbmn5rkx377vdvajq8xjg271-qt-full-5.14.2/lib/libQt5Core.so.5.14.2
+
+nix-locate Qt5CoreConfig.cmake
+libsForQt514.qt5.qtbase.dev                       8,126 r /nix/store/qhd5yxq9ll8nc92yfplgpnm1yqpj3pzn-qtbase-5.14.2-dev/lib/cmake/Qt5Core/Qt5CoreConfig.cmake
+
+FIXME set _IMPORT_PREFIX in qtbase-6.2.0-dev/lib/cmake/Qt6Core/Qt6CoreTargets-release.cmake
+old: $dev = /nix/store/g4pqvwxjq8yicd6irz9zg8d2fb3s1lrf-qtbase-6.2.0-dev
+new: $out = /nix/store/12h9m18mvzhvcsh57h58ysjayikis3yw-qtbase-6.2.0
+
+*/
+
+
+/*
+qt6 in gentoo https://github.com/gentoo/qt/pull/224
+
+tests go to share/qt6/tests
+
+	QT6_DATADIR=${QT6_PREFIX}/share/qt6
+	QT6_DOCDIR=${QT6_PREFIX}/share/qt6-doc
+	QT6_TRANSLATIONDIR=${QT6_DATADIR}/translations
+	QT6_EXAMPLESDIR=${QT6_DATADIR}/examples
+	QT6_TESTSDIR=${QT6_DATADIR}/tests
+*/
+})
