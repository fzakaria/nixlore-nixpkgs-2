From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] qt6.qtbase: implement splitBuildInstall, make qtbase build
Date: Sat, 16 Oct 2021 14:44:54 +0000
Message-ID: <141883.patch.e008e953f636@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/e008e953f636bb820168d7ae5f0af984bc48c82b
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

splitBuildInstall:
split buildPhase and installPhase into separate derivations
so we can debug installPhase without re-running buildPhase
---
 .../libraries/qt-6/modules/qtbase.nix         | 419 ++++++++++++++++--
 1 file changed, 387 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index b25ecec70c94..d1c0569ee90f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -2,6 +2,8 @@
 , src, patches, version, qtCompatVersion
 
 , coreutils, bison, flex, gdb, gperf, lndir, perl, pkg-config, python3
+, python3Packages # debug: split ninja build
+, bash # debug
 , which
 , cmake # used in configure
 , ninja # used in build
@@ -59,13 +61,16 @@ let
   qmakeCacheName = ".qmake.stash";
   debugSymbols = debug || developerBuild;
 
-  cacheBuildPhaseResult = true; # save the result of buildPhase in a separate derivation
-  # make easier to debug postInstall, postFixup
+  splitBuildInstall = true;
+  # TODO set default false
+  # run buildPhase in a separate derivation, to debug a broken installPhase
 
-pnameBase = "qtbase";
+  buildWithNinja = !splitBuildInstall;
+  # ninja makes it much harder to split buildPhase and installPhase
+  # build files are locked via mtime and murmurhash64 in .ninja_log
 
-qtbaseDrv = stdenv.mkDerivation {
-  pname = if cacheBuildPhaseResult then "${pnameBase}-buildPhaseResult" else pnameBase;
+qtbaseDrv = stdenv.mkDerivation rec {
+  pname = "qtbase";
   inherit qtCompatVersion src version;
   debug = debugSymbols;
   # note: git repo: git://code.qt.io/qt/qtbase.git
@@ -101,9 +106,9 @@ qtbaseDrv = stdenv.mkDerivation {
 
     # testing qt openvg: https://bugreports.qt.io/browse/QTBUG-25720
     # TODO allow to pass openvg impl as parameter to qtbase
-    openvg.shivavg # FIXME not detected
-    #openvg.monkvg # FIXME not detected
-    #openvg.amanithvg # commercial openvg impl
+    openvg.shivavg
+    #openvg.monkvg
+    #openvg.amanithvg
 
     libthai # for pango
     libdrm
@@ -143,14 +148,16 @@ qtbaseDrv = stdenv.mkDerivation {
     ++ lib.optional (libmysqlclient != null) libmysqlclient
     ++ lib.optional (postgresql != null) postgresql;
 
-  nativeBuildInputs = [ bison flex gperf lndir perl pkg-config which cmake ninja ccache xmlstarlet ]
-    ++ lib.optionals stdenv.isDarwin [ xcbuild ];
+  nativeBuildInputs = [ bison flex gperf lndir perl pkg-config which cmake ccache xmlstarlet ]
+    ++ lib.optional (!splitBuildInstall) ninja
+    ++ lib.optionals stdenv.isDarwin [ xcbuild ]
+    ++ [ python3 ] ++ (with python3Packages; [ mmh3 murmurhash ]); # debug: split ninja build
 
   propagatedNativeBuildInputs = [ lndir ];
 
   enableParallelBuilding = true;
 
-  outputs = if cacheBuildPhaseResult then [ "out" ] else [ "bin" "dev" "out" ];
+  outputs = [ "out" "bin" "dev" ];
 
   inherit patches;
 
@@ -214,6 +221,9 @@ qtbaseDrv = stdenv.mkDerivation {
   qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
   qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
 
+  # debug ninja: ninjaFlags = [ "-d" "explain" ];
+
+  # TODO what is setOutputFlags?
   setOutputFlags = false;
 
   # out-of-tree build in $PWD/build
@@ -250,15 +260,21 @@ qtbaseDrv = stdenv.mkDerivation {
     EOF
     }
 
+    [ -z "$(find . -name '.qmake.conf')" ] && echo "FIXME ERROR in postConfigure: .qmake.conf files not found"
+
     find . -name '.qmake.conf' | while read conf; do
         qmakeCacheInjectNixOutputs "$(dirname $conf)"
     done
   '';
 
-  #ninjaFlags = [ "--verbose" ]; # too noisy
-
   preBuild = ''
     export TERM=dumb # disable ninja line-clearing
+    echo "building qtbase ..."
+    t1_buildPhase=$(date +%s)
+  '';
+
+  postBuild = ''
+    echo "building qtbase done in $(($(date +%s) - $t1_buildPhase)) seconds"
   '';
 
   NIX_CFLAGS_COMPILE = toString ([
@@ -390,6 +406,7 @@ qtbaseDrv = stdenv.mkDerivation {
       "-inotify"
       # Without these, Qt stops working on kernels < 3.17. See:
       # https://github.com/NixOS/nixpkgs/issues/38832
+      # FIXME why support old kernels?
       "-no-feature-renameat2"
       "-no-feature-getentropy"
     ] ++ lib.optionals (cups != null) [
@@ -401,14 +418,116 @@ qtbaseDrv = stdenv.mkDerivation {
     ]
   );
 
-  cmakeFlags = if cacheBuildPhaseResult then [ "-DINSTALL_COMMAND=:" ] else [ ];
+  installPhaseYes = ''
+    runHook preInstall
+    ${if buildWithNinja then "ninja install" else "make install"}
+    runHook postInstall
+  '';
+
+  #outputs = [ "bin" "dev" "out" ];
+  # we must escape 
+  installPhase = if splitBuildInstall then ''
+    # do not run install hooks
+    #runHook preInstall
+    #runHook postInstall
+
+    echo debug installPhase: copy /build to $out
+    cp -r /build $out
+
+    ${if !buildWithNinja then "" else ''
+      # debug
+      cat >$out/get-mtime-millisec-of-all-files-recursive.sh <<'EOF'
+      #! ${bash}/bin/bash
+      read -d "" fileHandler <<'__EOF'
+      file="$1"
+      actual=$(stat -c%.Y "$file" | tr -d .)
+      echo "$actual $file"
+      __EOF
+      find . -exec sh -c "$fileHandler" 'dummyArgv0' '{}' \;
+      EOF
+      chmod +x $out/get-mtime-millisec-of-all-files-recursive.sh
+
+      # debug
+      # TODO murmurhash64 of files or build commands??
+      cat >$out/murmurhash-cli.py <<'EOF'
+      #! ${python3}/bin/python3
+      # https://github.com/milahu/murmurhash-cli-python
+      import sys
+      import mmh3
+      for path in sys.argv[1:]:
+        try:
+          bytes = open(path, 'rb').read()
+          hash3 = mmh3.hash_bytes(bytes).hex()
+          #print(f"{hash3[0:16]} {path}") # murmurhash3 64bit
+          print(f"{hash3[0:16]} {hash3} {path}") # murmurhash3 64bit + 128bit
+        except Exception as e:
+          print(f"error: {type(e).__name__}: {e} in file {path}")
+      EOF
+      chmod +x $out/murmurhash-cli.py
+
+      echo "debug: get file hashes ..."
+      # TODO should be same as in .ninja_log
+      (
+        cd $out/qtbase-everywhere-src-6.2.0/build
+        find . -exec $out/murmurhash-cli.py '{}' \; >$out/murmurhash.txt
+      )
+      echo "debug: get file hashes done $out/murmurhash.txt"
+
+      echo "debug: get file times ..."
+      # TODO should be same as in .ninja_log
+      (
+        cd $out/qtbase-everywhere-src-6.2.0/build
+        $out/get-mtime-millisec-of-all-files-recursive.sh >$out/filetimes.txt
+      )
+      echo "debug: get file times done $out/filetimes.txt"
+    ''}
+
+    echo "debug: create empty outputs bin + dev"
+    # fix: builder failed to produce output path for output 'bin'
+    mkdir -v $bin $dev
+
+    nixStoreEscaped=$(date +%s.%N | sha512sum -)
+    nixStoreEscaped=''${nixStoreEscaped:0:11}
+    echo "debug: nixStoreEscaped = $nixStoreEscaped"
+
+    outHash=''${out:11:32}
+    binHash=''${bin:11:32}
+    devHash=''${dev:11:32}
+
+    echo "debug: store escaped paths in $out/buildPhaseEscapedPaths"
+    cat >$out/buildPhaseEscapedPaths <<EOF
+    outHash=$outHash
+    binHash=$binHash
+    devHash=$devHash
+    nixStoreEscaped=$nixStoreEscaped
+    EOF
+
+    # a: /nix/store/a3vjswd3i42xy5hzxras78z0m40g9jk7-qtbase-6.2.0
+    # b: xxxxxxxxxxxa3vjswd3i42xy5hzxras78z0m40g9jk7-qtbase-6.2.0
+    #    ^          ^ outHash: 32 chars
+    #    ^ nixStoreEscaped: 11 chars
+
+    echo "debug: regex = s,/nix/store/($outHash|$binHash|$devHash),$nixStoreEscaped\1,g"
+
+    # note: the output paths also appear in binary files = *.so, etc
+    # so we use the same length as the original path
+    # tr -d '\0': fix "ignored null byte" when replacing binary files
+    (
+    cd $out
+    find . -type f | while read f
+    do
+      if [ -n "$(sed -i -E "s,/nix/store/($outHash|$binHash|$devHash),$nixStoreEscaped\1,g w /dev/stdout" "$f" | tr -d '\0')" ]
+      then
+        # file was replaced
+        echo "$f" >>$out/patched-files-with-escaped-output-paths.txt
+      fi
+    done
+    )
+    echo "debug: replaced install paths in $(wc -l $out/patched-files-with-escaped-output-paths.txt | cut -d' ' -f1) files. see $out/patched-files-with-escaped-output-paths.txt"
+  '' else installPhaseYes;
 
   # Move selected outputs.
-  # TODO dont install $out/mkspecs in the first place
-  preInstall = if cacheBuildPhaseResult then ''
-    cd ..
-    cp -r . $out
-  '' else ''
+  preInstall = ''
     echo preInstall 0
     echo find plugins folder
     find . -name plugins
@@ -441,8 +560,7 @@ qtbaseDrv = stdenv.mkDerivation {
   '';
 
   # Move selected outputs.
-  # TODO dont install $out/mkspecs in the first place
-  postInstall = if cacheBuildPhaseResult then ":" else ''
+  postInstall = ''
     echo postInstall 1
 
     # FIXME why is this both in pre and post install?
@@ -460,6 +578,8 @@ qtbaseDrv = stdenv.mkDerivation {
     echo postInstall done
   '';
 
+  # TODO set build root "build/" somewhere else
+  # for example in the hook functions, see preHook
   devTools = [
     "build/bin/fixqt4headers.pl"
     "build/bin/moc"
@@ -472,9 +592,18 @@ qtbaseDrv = stdenv.mkDerivation {
     "build/bin/uic"
   ];
 
-  # cwd is /build/qtbase*/build
-  postFixup = if cacheBuildPhaseResult then ":" else ''
-    #set -o xtrace # debug
+  fixupPhase = if splitBuildInstall then ''echo debug: skip fixupPhase'' else fixupPhaseYes;
+  fixupPhaseYes = ''
+    runHook preFixup
+    runHook postFixup
+  '';
+
+  # cwd is /build/qtbase-everywhere-src-6.2.0/build
+  # TODO refactor for splitBuildInstall: move everything after buildPhase to "let ... in",
+  # so we can modify installPhase, fixupPhase, ... without rebuilding the build derivation
+  postFixup = if splitBuildInstall then "echo debug: skip postFixup" else postFixupYes;
+  postFixupYes = ''
+    #PS4='+ Line $(expr $LINENO + 550): '; set -o xtrace # debug
 
     echo postFixup 1
     # Don't retain build-time dependencies like gdb.
@@ -544,15 +673,241 @@ qtbaseDrv = stdenv.mkDerivation {
 
 in
 
-if !cacheBuildPhaseResult then qtbaseDrv
+if !splitBuildInstall then qtbaseDrv
 else stdenv.mkDerivation {
-  # TODO install qtbaseDrv
   buildInputs = [ qtbaseDrv ];
-  pname = pnameBase;
-  version = qtbaseDrv.version;
-  outputs = [ "bin" "dev" "out" ];
-  buildPhase = ''
-    echo TODO qtbaseDrv ${qtbaseDrv}
-    exit 1
+  nativeBuildInputs = qtbaseDrv.nativeBuildInputs;
+  inherit (qtbaseDrv) preHook fix_qt_builtin_paths fix_qt_module_paths; # fixQtModulePaths fixQtBuiltinPaths moveQtDevTools
+  inherit (qtbaseDrv) pname version outputs;
+
+  # pname must have same length in both qtbaseDrv and qtbase, so binary patching is less risky
+  src = qtbaseDrv.out;
+
+  # TODO replace qtbase-everywhere-src-6.2.0 with sourceRoot from qtbaseDrv
+  unpackPhase = ''
+    echo "installing from cached build ${qtbaseDrv}"
+
+    # this takes about 30 seconds for qtbase. we must copy to get write access
+    echo "copying cached build files ..."
+    t1=$(date +%s)
+    cp -rap ${qtbaseDrv}/qtbase-everywhere-src-6.2.0 /build/
+    echo "copying cached build files done in $(($(date +%s) - $t1)) seconds"
+
+    chmod -R +w /build
+
+    # set: nixStoreEscaped outHash binHash devHash
+    source ${qtbaseDrv}/buildPhaseEscapedPaths
+
+    outHashNew=''${out:11:32}
+    binHashNew=''${bin:11:32}
+    devHashNew=''${dev:11:32}
+
+    # replace install paths
+    echo "replacing output hashes:"
+    echo "  out: $outHash -> $outHashNew"
+    echo "  bin: $binHash -> $binHashNew"
+    echo "  dev: $devHash -> $devHashNew"
+
+    (
+    cd /build
+    cat ${qtbaseDrv}/patched-files-with-escaped-output-paths.txt | while read f
+    do
+      if [ "$f" = "./env-vars" ]; then continue; fi
+      if [ ! -e "$f" ]
+      then
+        echo "fatal error: no such file: $f"
+        exit 1
+      fi
+      if [ -n "$(
+        sed -i -E "s,$nixStoreEscaped$outHash,/nix/store/$outHashNew,g w /dev/stdout" "$f" | tr -d '\0'
+        sed -i -E "s,$nixStoreEscaped$binHash,/nix/store/$binHashNew,g w /dev/stdout" "$f" | tr -d '\0'
+        sed -i -E "s,$nixStoreEscaped$devHash,/nix/store/$devHashNew,g w /dev/stdout" "$f" | tr -d '\0'
+      )" ]
+      then
+        echo "replaced $(echo "$sedOutput" | wc -l | cut -d' ' -f1) paths in $f"
+      else
+        echo "fatal error: no paths replaced in $f"
+        exit 1
+      fi
+    done
+    )
+
+    # this is working
+    if false; then
+    # debug: verify patched output paths (slow)
+    echo "debug: test replacement of old hashes ..."
+    echo "grep -HnE ($outHash|$binHash|$devHash)"
+    echo "this should be empty:"
+    find /build -type f -not -path /build/env-vars \
+      -exec grep -HnEa ".{50}($outHash|$binHash|$devHash).{50}" '{}' \;
+    echo ":this should be empty"
+    diff -u0 ${qtbaseDrv}/qtbase-everywhere-src-6.2.0/build/cmake_install.cmake /build/qtbase-everywhere-src-6.2.0/build/cmake_install.cmake || true
+    fi
+
+    ${if !buildWithNinja then "" else /* much more complex than cmake ... */ ''
+      cd /build/qtbase-everywhere-src-6.2.0/build
+
+      echo "debug: restoring timestamps in /build to prevent rerun_cmake"
+      if [ "$(head -n 1 .ninja_log)" != "# ninja log v5" ]
+      then
+        echo "fatal error: unexpected format of ${qtbaseDrv}/qtbase-everywhere-src-6.2.0/build/.ninja_log:"
+        head -n 1 .ninja_log
+        exit 1
+      fi
+
+      mv .ninja_log .ninja_log.bak
+      echo "# ninja log v5" >.ninja_log
+      # https://github.com/m-ou-se/ninj/issues/13
+      #while IFS=$'\t' read -r buildTimeStart buildTimeEnd fileTimeModify filePath buildCommandHash
+      while IFS=$'\t' read -r buildTimeStart buildTimeEnd fileTimeModify filePath fileHash
+      do
+        TAB=$'\t'
+        fileTimeModify=1000000000 # stat -c %.Y build/ # modify time is zero in nix store
+        ##############murmurhash3_64=$(python -c 'import mmh3; "".join("{:02x}".format(x) for x in mmh3.hash_bytes("sdf")[0:8])')
+        echo "$buildTimeStart$TAB$buildTimeEnd$TAB$fileTimeModify$TAB$filePath$TAB$fileHash" >>.ninja_log
+        if false
+        then
+          echo "buildTimeStart = $buildTimeStart"
+          echo "buildTimeEnd = $buildTimeEnd"
+          echo "fileTimeModify = $fileTimeModify"
+          echo "filePath = $filePath"
+          echo "fileHash = $fileHash"
+        fi
+      done < <(tail -n +2 .ninja_log.bak)
+
+      diff -u --color=always <(head .ninja_log.bak) <(head .ninja_log) || true
+    ''}
   '';
+
+  # wontfix? "ninja install" will always run RERUN_CMAKE
+  # [0/1] Re-running CMake...
+  # https://lists.llvm.org/pipermail/llvm-dev/2019-May/132592.html
+  installPhase = if buildWithNinja then ''
+    touch build.ninja # update mtime
+    # debug: show some file times, compare with .ninja_log
+    stat -c $'wxyz %.W %.X %.Y %.Z %n' build.ninja CMakeFiles/3.21.2/CMakeCCompiler.cmake
+    #ninja install
+    cd /build/qtbase-everywhere-src-6.2.0/build
+    ninja -d explain install # debug
+  '' else ''
+    cd /build/qtbase-everywhere-src-6.2.0/build
+    cmake -P cmake_install.cmake
+    # -Wdev --debug-output --trace # debug cmake
+  '';
+  # "make install" calls "cmake -P ..."
+
+  dontConfigure = true;
+  dontWrapQtApps = true;
+  dontBuild = true;
+
+  preInstall = ''
+    echo "splitBuildInstall install: preInstall"
+    #find . build.ninja # FIXME no such file
+
+    echo "splitBuildInstall install: preInstall: ls"; ls; echo "ls done"
+
+    # TODO patch install paths
+    # is this easy to solve?
+    # or ... use outputs = [ "out" "bin" "dev" ] in qtbaseDrv
+    # but patch the makefiles, so there are no more references to $out $bin $dev
+
+    echo "qtbaseDrv = ${qtbaseDrv}"
+    #echo "mkDerivation2: preInstall: ls"; ls; echo "ls done"
+    #source env-vars # load env from buildPhase
+  '' + qtbaseDrv.preInstall;
+
+  postInstall = ''
+    echo "splitBuildInstall install: postInstall"
+  '' + qtbaseDrv.postInstall;
+
+  postFixup = ''
+    echo "splitBuildInstall install: postFixup"
+  '' +
+  #'' + qtbaseDrv.postFixupYes;
+  ''
+    # copy-paste from the build derivation
+    # TODO move this back as soon as it works
+
+    #PS4='+ Line $(expr $LINENO + 550): '; set -o xtrace # debug
+
+    echo postFixup 1
+    # Don't retain build-time dependencies like gdb.
+
+    # noisy: echo "find $dev"; find $dev
+
+    #echo "find $bin"; find $bin
+    # FIXME qtbase-6.2.0-bin: No such file or directory
+
+    if false; then
+    echo "searching mkspecs/qconfig.pri ..."
+    find $dev -path '*/mkspecs/qconfig.pri'
+    find $out -path '*/mkspecs/qconfig.pri'
+    echo "searching mkspecs/qconfig.pri done"
+    # -> $out/mkspecs/qconfig.pri
+    fi
+
+    # FIXME why is this not in $dev?
+    #sed '/QMAKE_DEFAULT_.*DIRS/ d' -i $dev/mkspecs/qconfig.pri
+    sed '/QMAKE_DEFAULT_.*DIRS/ d' -i $out/mkspecs/qconfig.pri
+
+    echo postFixup 3
+    # FIXME fixQtModulePaths: command not found
+    fixQtModulePaths "''${!outputDev}/mkspecs/modules" || {
+      echo FIXME fixQtModulePaths failed
+    }
+
+    echo postFixup 4
+    # FIXME fixQtBuiltinPaths: command not found
+    fixQtBuiltinPaths "''${!outputDev}" '*.pr?' || {
+      echo FIXME fixQtBuiltinPaths failed
+    }
+
+    echo "postFixup ls:"; ls; echo ":postFixup ls"
+
+    # debug
+    echo "postFixup: find bin"
+    find bin || {
+      echo FIXME find bin failed
+    }
+
+    echo postFixup 5
+    # Move development tools to $dev
+    # FIXME moveQtDevTools: command not found
+    moveQtDevTools || {
+      echo FIXME moveQtDevTools failed
+      echo "ls:"; ls; echo ":ls"
+    }
+
+    # debug
+    echo "postFixup: find bin 2"
+    find bin || {
+      echo FIXME find bin 2 failed
+    }
+
+    # fix: error: builder for 'qtbase-6.2.0.drv' failed to produce output path for output 'bin'
+    # TODO how is this working in qt5?
+    set -o xtrace
+    echo "debug: bin = $bin"
+    mkdir -v $bin
+    cp -r --verbose bin $bin
+    set +o xtrace
+
+    echo postFixup 6
+    moveToOutput bin "$dev" || {
+      echo FIXME postFixup command failed: moveToOutput bin "$dev"
+      echo "ls:"; ls; echo ":ls"
+    }
+
+    echo postFixup done
+
+    echo "debug: manually copying plugins to bin output $bin"
+    echo "FIXME better? are the plugins discoverable in this location?"
+    mkdir -v -p $bin/lib/qt-${version}
+    cp -r plugins $bin/lib/qt-${version}
+
+    echo "out = $out"
+    echo "bin = $bin"
+    echo "dev = $dev"
+  '';
+
 }
