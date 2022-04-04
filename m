From: "Tomas Morstein" <tomas.morstein@idea.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] yottadb: bump version to 2.02 and hardcode the git versions
Date: Mon, 04 Apr 2022 18:52:04 +0000
Message-ID: <167220.patch.1167bbf75799@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220/commits/1167bbf75799e25e326191a5d9f747c4492e010c
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* move away from a r1.38 fork, r2.02 has the NixOS specific patch merged
  in the official upstream
* move `systemd.tmofiles.rules` from `programs.yottadb` to the package
  itself, so that the package (and its different versions) can manage
  its own tmpfile rules
* fix ASAN integration
* patch the CMake dependency on Git describe, so that we don't need to
  keep the `.git` and do `git reset --hard` and other things
* fix the issue with CMake trying to access `/etc/os-release` (which
  not used at the end, AFAIK)
* use `substitute` instead of plain `sed`
* remove ARM platforms that we could not test on (yet)
---
 nixos/modules/programs/yottadb.nix            |  28 +-
 nixos/tests/yottadb.nix                       |   8 +-
 pkgs/by-name/yo/yottadb/build-from-source.nix | 277 ++++++++++++++++++
 pkgs/by-name/yo/yottadb/package.nix           | 245 +---------------
 4 files changed, 296 insertions(+), 262 deletions(-)
 create mode 100644 pkgs/by-name/yo/yottadb/build-from-source.nix

diff --git a/nixos/modules/programs/yottadb.nix b/nixos/modules/programs/yottadb.nix
index f7d9368cc768..be2037209e16 100644
--- a/nixos/modules/programs/yottadb.nix
+++ b/nixos/modules/programs/yottadb.nix
@@ -1,14 +1,13 @@
 { config, pkgs, lib, ... }:
 
-with lib;
 let
   cfg = config.programs.yottadb;
 in {
   options.programs.yottadb = {
-    enable = mkEnableOption "YottaDB";
+    enable = lib.mkEnableOption "YottaDB";
 
-    package = mkPackageOption pkgs "YottaDB" {
-      default = [ "yottadb" ];
+    package = lib.mkPackageOption pkgs "YottaDB" {
+      default = [ "yottadb.latest" ];
     };
   };
 
@@ -16,25 +15,8 @@ in {
     let
       package = cfg.package;
     in
-    mkIf cfg.enable {
+    lib.mkIf cfg.enable {
       environment.systemPackages = [ package ];
-
-      # boot.specialFileSystems.${package.ydbSecRunDir} = {
-      #   fsType = "tmpfs";
-      #   options = [ "nodev" "mode=755" "size=32M" ];
-      # };
-
-      systemd.tmpfiles.rules = [
-        # Create `gtmsrcshrdir` with the right permissions and ownership
-        "d  ${package.ydbSecRunDir}/gtmsecshrdir 0500 root root"
-
-        # Copy `gtmsecshr` binary and set the right permissions and ownership
-        "C+ ${package.ydbSecRunDir}/gtmsecshrdir/gtmsecshr - - - - ${package}/dist/gtmsecshr-real"
-        "z  ${package.ydbSecRunDir}/gtmsecshrdir/gtmsecshr 4500 root root"
-
-        # Copy `gtmsecshr` *wrapper* binary and set the right permissions and ownership
-        "C+ ${package.ydbSecRunDir}/gtmsecshr - - - - ${package}/dist/gtmsecshr-wrap"
-        "z  ${package.ydbSecRunDir}/gtmsecshr 4555 root root"
-      ];
+      systemd.tmpfiles.packages = [ package ];
     };
 }
diff --git a/nixos/tests/yottadb.nix b/nixos/tests/yottadb.nix
index b8568e75ea4e..fb9f069ab40d 100644
--- a/nixos/tests/yottadb.nix
+++ b/nixos/tests/yottadb.nix
@@ -1,8 +1,10 @@
 import ./make-test-python.nix ({ pkgs, ...} :
 let
-  ydbWithAsan = pkgs.yottadb.overrideAttrs (_prev: {
+  # TODO: test co-existence of multiple versions
+  ydbBase = pkgs.yottadb.latest;
+  ydbWithAsan = ydbBase.override {
     enableAsan = true;
-  });
+  };
   ydbTestRtn = pkgs.writeText "ydbTest.m" ''
     writeDb N I F I=0:1:100 S ^ydbTest(I)=$J
       ZHALT $G(^ydbTest($R(100)))'=$J
@@ -39,7 +41,7 @@ in {
         package = ydbWithAsan;
       };
       environment = {
-        systemPackages = [ ydbWithAsan pkgs.lsof ];
+        systemPackages = [ pkgs.lsof ];
         variables = {
           ydb_routines = "${ydbWithAsan}/lib/libyottadbutil-utf8.so /tmp/";
           ydb_gbldir = "/tmp/ydbtest.gld";
diff --git a/pkgs/by-name/yo/yottadb/build-from-source.nix b/pkgs/by-name/yo/yottadb/build-from-source.nix
new file mode 100644
index 000000000000..de7a3ea19a9d
--- /dev/null
+++ b/pkgs/by-name/yo/yottadb/build-from-source.nix
@@ -0,0 +1,277 @@
+{
+  ydbVersion,
+  ydbCommitRef,
+  ydbNixHash,
+
+  enableAsan ? false,
+
+  lib,
+  config,
+  makeWrapper,
+  stdenv,
+  writeText,
+  writeScript,
+
+  cmake,
+  coreutils-full,
+  elfutils,
+  fetchFromGitLab,
+  git,
+  glibcLocales,
+  libxcrypt,
+  icu,
+  ncurses,
+  readline,
+  openssl,
+  pkg-config,
+  tcsh,
+  util-linux,
+  zlib,
+
+  nixosTests
+}:
+
+# To test this package, go to $NIXPKGS/nixos/tests and run:
+#   $ $(nix-build -A driverInteractive yottadb.nix)/bin/nixos-test-driver -I
+#   >>> test_script()
+#
+# Or non-interactive:
+#   $ $(nix-build -A driver yottadb.nix)/bin/nixos-test-driver
+
+stdenv.mkDerivation rec {
+  pname = "yottadb";
+  version = "${ydbVersion}";
+
+  src = fetchFromGitLab {
+    owner = "YottaDB";
+    repo = "DB/YDB";
+    rev = "${ydbCommitRef}";
+    hash = "${ydbNixHash}";
+  };
+
+  env.NIX_CFLAGS_COMPILE = "-DYDB_EXTERNAL_SECSHR_PARENT_DIR=\"${ydbSecRunDir}\"";
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    coreutils-full
+    elfutils.dev
+    glibcLocales
+    libxcrypt
+    icu
+    openssl
+    util-linux
+
+    cmake
+    git
+    icu.dev
+    makeWrapper
+    ncurses
+    readline
+    pkg-config
+    tcsh
+    zlib
+  ];
+
+  buildInputs = [
+    coreutils-full
+    elfutils.dev
+    glibcLocales
+    libxcrypt
+    icu
+    openssl
+    util-linux
+  ];
+
+  asanOptions = lib.concatStringsSep ":"
+    (lib.mapAttrsToList (x: y: "${x}=${if y then "1" else "0"}") {
+      detect_leaks = false;
+      disable_coredump = false;
+      unmap_shadow_on_exit = true;
+      abort_on_error = true;
+    });
+
+  cmakeFlags = [
+    (lib.cmakeOptionType "filepath" "YDB_INSTALL_DIR" "${placeholder "out"}/dist")
+    (lib.cmakeBool "ENABLE_ASAN" enableAsan)
+  ];
+
+  gitWatcherMock = writeText "git-watcher-mock.cmake" ''
+    add_custom_target(check_git_repository DEPENDS ''${POST_CONFIGURE_FILE})
+    set(YDB_RELEASE_STAMP "19700101 00:00 ${ydbCommitRef} (nixpkgs@${lib.version})")
+    configure_file("''${PRE_CONFIGURE_FILE}" "''${POST_CONFIGURE_FILE}" @ONLY)
+  '';
+
+  etcOsReleaseMock = writeText "" ''
+    ID=nixos
+    NAME="NixOS"
+  '';
+
+  postPatch = ''
+    cp ${gitWatcherMock} cmake/git-watcher.cmake
+    substituteInPlace CMakeLists.txt sr_unix/ydbinstall.sh \
+      --replace "/etc/os-release" "${etcOsReleaseMock}"
+  '';
+
+  preBuild = ''
+    # Make sure that we can find all the runtime libs in order to
+    # use the freshly built M compiler to build the M code...
+    export LD_LIBRARY_PATH="${lib.makeLibraryPath buildInputs}:$LD_LIBRARY_PATH"
+
+    # Only applicable when built with enableAsan=true
+    export ASAN_OPTIONS="${asanOptions}"
+  '';
+
+  # NOTE: Setting exec_prefix=@@YDB_EXEDIR@@, includedir=@@YDB_INCDIR@@
+  # and libdir=@@YDB_LIBDIR@@ breaks dependent software (YDBRust for
+  # instance) for some reason.
+  yottadbPkgConfigTemplate = writeText "yottadb.pc.in" ''
+    prefix=@@YDB_DIST@@
+
+    exec_prefix=''${prefix}
+    includedir=''${prefix}
+    libdir=''${exec_prefix}
+
+    Name: YottaDB
+    Description: YottaDB database library
+    Version: ${version}
+    Cflags: -I''${includedir}
+    Libs: -L''${libdir} -lyottadb -Wl,-rpath,''${libdir}
+  '';
+
+  ydbSecRunDir = "/run/${pname}/${version}";
+
+  yottadbGde = writeScript "gde" ''
+    #!/usr/bin/env bash
+    # Use bin/yottadb, not dist/yottadb (see the note on yottadb-shell wrapper)
+    exec @@YDB_PKG_DIR@@/bin/yottadb -r GDE "$@"
+  '';
+
+  postInstall = ''
+    set -x
+    # NOTE: In future, consider using a patched versions
+    # of `ydbinstall` and `configure` scripts while
+    # adding Nix-specific changes on top of that.
+
+    mkdir -p $out/bin $out/lib $out/dist/utf8
+    mkdir -p $out/lib/pkgconfig $out/include
+
+    cd $out/dist
+
+    mkdir -p $out/lib/tmpfiles.d/
+    cat > $out/lib/tmpfiles.d/${pname}.conf << EOF
+      # Create `gtmsrcshrdir` with the right permissions and ownership
+      d  ${ydbSecRunDir}/gtmsecshrdir 0500 root root
+
+      # Copy `gtmsecshr` binary and set the right permissions and ownership
+      C+ ${ydbSecRunDir}/gtmsecshrdir/gtmsecshr - - - - $out/dist/gtmsecshr-real
+      z  ${ydbSecRunDir}/gtmsecshrdir/gtmsecshr 4500 root root
+
+      # Copy `gtmsecshr` *wrapper* binary and set the right permissions and ownership
+      C+ ${ydbSecRunDir}/gtmsecshr - - - - $out/dist/gtmsecshr-wrap
+      z  ${ydbSecRunDir}/gtmsecshr 4555 root root
+    EOF
+
+    mv gtmsecshr gtmsecshr-wrap
+    mv gtmsecshrdir/gtmsecshr gtmsecshr-real
+    rmdir gtmsecshrdir
+    ln -s ${ydbSecRunDir}/gtmsecshrdir .
+    ln -s ${ydbSecRunDir}/gtmsecshr .
+
+    # Make sure we have ICU in library path (why is this needed only for ICU?)
+    # NOTE: make{Binary}Wrapper can manipulate argv0, but not /proc/self/comm
+    # so we will cheat a bit and have the following call structure:
+    #   $out/bin/yottadb -> $out/dist/yottadb-shell -> $out/dist/yottadb
+    makeWrapper "$out/dist/yottadb" "$out/dist/yottadb-shell" \
+      --prefix LD_LIBRARY_PATH ":" "${lib.makeLibraryPath [ icu ]}" \
+      --set-default ydb_dist $out/dist/utf8 \
+      --set-default ydb_chset UTF-8 \
+      --set-default ydb_icu_version $(icu-config --version) \
+      --set-default LANG en_US.UTF-8 \
+      --set-default LC_ALL en_US.UTF-8
+
+    cd $out/dist
+    ln -rs yottadb mumps
+    substitute "${yottadbGde}" gde --replace "@@YDB_PKG_DIR@@" "$out"
+    chmod a+x gde
+    for utl in dse ftok gde gtcm_gnp_server gtcm_pkdisp gtcm_play gtcm_server gtcm_shmclean lke mupip semstat2 yottadb mumps ; do
+      ln -rs $utl ../bin/
+      ln -rs $utl ./utf8/
+    done
+    # The bin/yottadb will point to the yottadb-shell wrapper that
+    # has most of the runtime environment vars set automatically
+    # (also see the note on yottadb-shell makeWrapper)
+    ln -rsf "$out/dist/yottadb-shell" $out/bin/yottadb
+    ln -rsf "$out/dist/yottadb-shell" $out/bin/mumps
+    ln -rs libyottadb.so ../lib/
+    for inc in $(find -maxdepth 1 -mindepth 1 -name '*.h') ; do
+      ln -rs $inc ../include/
+      ln -rs $inc ./utf8/
+    done
+
+    ln -rs $out/dist/gtmsecshrdir $out/dist/utf8/gtmsecshrdir
+    ln -rs $out/dist/gtmsecshr $out/dist/utf8/gtmsecshr
+
+    substitute "${yottadbPkgConfigTemplate}" "$out/lib/pkgconfig/yottadb.pc" \
+      --replace "@@YDB_DIST@@" "$out/dist" \
+      --replace "@@YDB_EXEDIR@@" "$out/bin" \
+      --replace "@@YDB_INCDIR@@" "$out/include" \
+      --replace "@@YDB_LIBDIR@@" "$out/lib"
+
+    # Embed source to OBJs, so that we can drop SRCs
+    export ydb_compile="-embed_source -noignore"
+
+    # Build M-mode dist
+    export ydb_dist=$out/dist ydb_chset=M
+    cd $ydb_dist
+    $out/bin/yottadb -r %XCMD 'zhalt $s($zyre["r${version}":0,1:127)&$s($zch="M":0,1:126)'
+    $out/bin/yottadb -r %XCMD 'zhalt $s($zrel["r${ydbCommitRef}":0,1:127)&$s($zch="M":0,1:126)'
+    $out/bin/yottadb -r %XCMD 'd SILENT^%RSEL("*","SRC") s x="" f  s x=$o(%ZR(x)) q:x=""  w "["_$zch_"] Building "_x_" ...",! zl $tr(x,"%","_")'
+
+    # Build UTF8-mode dist
+    for rtn in *.m *.gld *.dat ; do
+      ln -rs $rtn utf8/
+    done
+    unset ydb_chset ydb_icu_version ydb_dist
+    cd $out/dist/utf8
+    $out/bin/yottadb -r %XCMD 'zhalt $s($zyre["$r{version}":0,1:127)&$s($zch="UTF-8":0,1:126)'
+    $out/bin/yottadb -r %XCMD 'zhalt $s($zrel["$r{ydbCommitRef}":0,1:127)&$s($zch="UTF-8":0,1:126)'
+    $out/bin/yottadb -r %XCMD 'd SILENT^%RSEL("*","SRC") s x="" f  s x=$o(%ZR(x)) q:x=""  w "["_$zch_"] Building "_x_" ...",! zl $tr(x,"%","_")'
+
+    # Wipe SRCs as Nix is read-only and sets both .o and .m to the same mtime, so compiler tries to compile all the time, but cannot write
+    rm -f $out/dist/*.m $out/dist/utf8/*.m
+
+    # Also generate a single libyottadbutil.so to consolidate all system routines
+    libYdbUtil=libyottadbutil
+    isarmYdb=$(file $ydb_dist/yottadb | grep -wc "ARM" || true)
+    ldflags="-shared"
+    if [ "$isarmYdb" -eq 1 ] ; then
+      ldcmd="cc"  # Linux on ARM builds shared ELFs only using 'cc', not 'ld'
+    else
+      ldcmd="ld.gold"
+    fi
+    cd $out/dist
+    $ldcmd $ldflags -o $libYdbUtil.so *.o
+    ln -rs $libYdbUtil.so ../lib/$libYdbUtil-m.so
+    cd $out/dist/utf8
+    $ldcmd $ldflags -o $libYdbUtil.so *.o
+    ln -rs $libYdbUtil.so ../../lib/$libYdbUtil-utf8.so
+
+    # Default is UTF-8
+    cd $out/lib
+    ln -rs $libYdbUtil-utf8.so $libYdbUtil.so
+  '';
+
+  passthru.tests = nixosTests.yottadb;
+
+  meta = with lib; {
+    description = "A proven Multi-Language NoSQL database engine";
+    homepage = "https://gitlab.com/YottaDB/DB/YDB";
+    license = licenses.afl3;
+    maintainers = [ maintainers.ztmr ];
+
+    # NOTE: Linux on ARM should be supported, but we haven't tested it
+    platforms = [ "x86_64-linux" ];
+  };
+}
+
diff --git a/pkgs/by-name/yo/yottadb/package.nix b/pkgs/by-name/yo/yottadb/package.nix
index 00b14f36a17b..71cffecb9c51 100644
--- a/pkgs/by-name/yo/yottadb/package.nix
+++ b/pkgs/by-name/yo/yottadb/package.nix
@@ -1,242 +1,15 @@
-{
-  lib,
-  config,
-  makeWrapper,
-  stdenv,
-  writeText,
-  writeScript,
+{ callPackage }:
 
-  cmake,
-  coreutils-full,
-  elfutils,
-  fetchFromGitLab,
-  git,
-  glibcLocales,
-  libxcrypt,
-  icu,
-  ncurses,
-  readline,
-  openssl,
-  pkg-config,
-  tcsh,
-  util-linux,
-  zlib
-}:
+# NOTE: `ydbCommitRef` MUST be a commit, since it is used in `YDB_RELEASE_STAMP`
+# This is why we are fetching the source by the commit hash and not simply by the version tag.
 
-# To test this package, go to $NIXPKGS/nixos/tests and run:
-#   $ $(nix-build -A driverInteractive yottadb.nix)/bin/nixos-test-driver -I
-#   >>> test_script()
-#
-# Or non-interactive:
-#   $ $(nix-build -A driver yottadb.nix)/bin/nixos-test-driver
+rec {
+  latest = r202;
 
-stdenv.mkDerivation rec {
-  pname = "yottadb";
-  version = "1.38-git-8c7f5808";
-
-  src = fetchFromGitLab {
-    owner = "YottaDB";
-    repo = "DB/YDB";
-    # rev = "r${version}";
-    rev = "8c7f5808a019fc6a9de21a0739a02eb29b752188";
-    leaveDotGit = true;
-    hash = "sha256-sXzHZJ8MXxZwiRT27FKVRrCx/jF4ZA78L/hnoGPIzDE=";
-  };
-
-  NIX_CFLAGS_COMPILE = "-DYDB_EXTERNAL_SECSHR_PARENT_DIR=\"${ydbSecRunDir}\"";
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = buildInputs ++ [
-    cmake
-    git
-    icu.dev
-    makeWrapper
-    ncurses
-    readline
-    pkg-config
-    tcsh
-    zlib
-  ];
-
-  buildInputs = [
-    coreutils-full
-    elfutils.dev
-    glibcLocales
-    libxcrypt
-    icu
-    openssl
-    util-linux
-  ];
-
-  # The version number is generated using git-describe
-  # and any code patching makes this version number dirty.
-  # Do not modify the git repo in any way!
-  dontFixCmake = true;
-
-  enableAsan = false;
-
-  asanOptions = lib.concatStringsSep ":"
-    (lib.mapAttrsToList (x: y: "${x}=${if y then "1" else "0"}") {
-      detect_leaks = false;
-      disable_coredump = false;
-      unmap_shadow_on_exit = true;
-      abort_on_error = true;
-    });
-
-  cmakeFlags = if enableAsan then [ "-DENABLE_ASAN=ON" ] else [];
-
-  preConfigure = ''
-    # The following cannot be passed to cmakeFlags directly due
-    # to variable substitution
-    cmakeFlags="$cmakeFlags -DYDB_INSTALL_DIR:STRING=$out/dist"
-  '';
-
-  prePatch = ''
-    # Revert any potential repo modifications to keep the release clean
-    git reset --hard
-  '';
-
-  preBuild = ''
-    # Make sure that we can find all the runtime libs in order to
-    # use the freshly built M compiler to build the M code...
-    export LD_LIBRARY_PATH="${lib.makeLibraryPath buildInputs}:$LD_LIBRARY_PATH"
-  '';
-
-  # NOTE: Setting exec_prefix=@@YDB_EXEDIR@@, includedir=@@YDB_INCDIR@@
-  # and libdir=@@YDB_LIBDIR@@ breaks dependent software (YDBRust for
-  # instance) for some reason.
-  yottadbPkgConfigTemplate = writeText "yottadb.pc.in" ''
-    prefix=@@YDB_DIST@@
-
-    exec_prefix=''${prefix}
-    includedir=''${prefix}
-    libdir=''${exec_prefix}
-
-    Name: YottaDB
-    Description: YottaDB database library
-    Version: ${version}
-    Cflags: -I''${includedir}
-    Libs: -L''${libdir} -lyottadb -Wl,-rpath,''${libdir}
-  '';
-
-  # Managed by `systemd-tmpfiles` via `program.yottadb` module
-  ydbSecRunDir = "/var/lib/yottadb/${version}";
-
-  yottadbGde = writeScript "gde" ''
-    #!/usr/bin/env bash
-    # Use bin/yottadb, not dist/yottadb (see the note on yottadb-shell wrapper)
-    exec @@YDB_PKG_DIR@@/bin/yottadb -r GDE "$@"
-  '';
-
-  postInstall = ''
-    set -x
-    # NOTE: In future, consider using a patched versions
-    # of `ydbinstall` and `configure` scripts while
-    # adding Nix-specific changes on top of that.
-
-    # Only applicable when built with enableAsan=true
-    export ASAN_OPTIONS="${asanOptions}"
-
-    mkdir -p $out/bin $out/lib $out/dist/utf8
-    mkdir -p $out/lib/pkgconfig $out/include
-
-    cd $out/dist
-
-    mv gtmsecshr gtmsecshr-wrap
-    mv gtmsecshrdir/gtmsecshr gtmsecshr-real
-    rmdir gtmsecshrdir
-    ln -s ${ydbSecRunDir}/gtmsecshrdir .
-    ln -s ${ydbSecRunDir}/gtmsecshr .
-
-    # Make sure we have ICU in library path (why is this needed only for ICU?)
-    # NOTE: make{Binary}Wrapper can manipulate argv0, but not /proc/self/comm
-    # so we will cheat a bit and have the following call structure:
-    #   $out/bin/yottadb -> $out/dist/yottadb-shell -> $out/dist/yottadb
-    makeWrapper "$out/dist/yottadb" "$out/dist/yottadb-shell" \
-      --prefix LD_LIBRARY_PATH ":" "${lib.makeLibraryPath [ icu ]}" \
-      --set-default ydb_dist $out/dist/utf8 \
-      --set-default ydb_chset UTF-8 \
-      --set-default ydb_icu_version $(icu-config --version) \
-      --set-default LANG en_US.UTF-8 \
-      --set-default LC_ALL en_US.UTF-8
-
-    cd $out/dist
-    ln -rs yottadb mumps
-    sed -e "s,@@YDB_PKG_DIR@@,$out,g" "${yottadbGde}" > gde
-    chmod a+x gde
-    for utl in dse ftok gde gtcm_gnp_server gtcm_pkdisp gtcm_play gtcm_server gtcm_shmclean lke mupip semstat2 yottadb mumps ; do
-      ln -rs $utl ../bin/
-      ln -rs $utl ./utf8/
-    done
-    # The bin/yottadb will point to the yottadb-shell wrapper that
-    # has most of the runtime environment vars set automatically
-    # (also see the note on yottadb-shell makeWrapper)
-    ln -rsf "$out/dist/yottadb-shell" $out/bin/yottadb
-    ln -rsf "$out/dist/yottadb-shell" $out/bin/mumps
-    ln -rs libyottadb.so ../lib/
-    for inc in $(find -maxdepth 1 -mindepth 1 -name '*.h') ; do
-      ln -rs $inc ../include/
-      ln -rs $inc ./utf8/
-    done
-
-    ln -rs $out/dist/gtmsecshrdir $out/dist/utf8/gtmsecshrdir
-    ln -rs $out/dist/gtmsecshr $out/dist/utf8/gtmsecshr
-
-    sed -e s,@@YDB_DIST@@,$out/dist,g \
-        -e s,@@YDB_EXEDIR@@,$out/bin,g \
-        -e s,@@YDB_INCDIR@@,$out/include,g \
-        -e s,@@YDB_LIBDIR@@,$out/lib,g \
-        ${yottadbPkgConfigTemplate} > $out/lib/pkgconfig/yottadb.pc
-
-    # Embed source to OBJs, so that we can drop SRCs
-    export ydb_compile="-embed_source -noignore"
-
-    # Build M-mode dist
-    export ydb_dist=$out/dist ydb_chset=M
-    cd $ydb_dist
-    $out/bin/yottadb -r %XCMD 'zhalt $s($zyre["r${version}":0,1:127)&$s($zch="M":0,1:126)'
-    $out/bin/yottadb -r %XCMD 'd SILENT^%RSEL("*","SRC") s x="" f  s x=$o(%ZR(x)) q:x=""  w "["_$zch_"] Building "_x_" ...",! zl $tr(x,"%","_")'
-
-    # Build UTF8-mode dist
-    for rtn in *.m *.gld *.dat ; do
-      ln -rs $rtn utf8/
-    done
-    unset ydb_chset ydb_icu_version ydb_dist
-    cd $out/dist/utf8
-    $out/bin/yottadb -r %XCMD 'zhalt $s($zyre["$r{version}":0,1:127)&$s($zch="UTF-8":0,1:126)'
-    $out/bin/yottadb -r %XCMD 'd SILENT^%RSEL("*","SRC") s x="" f  s x=$o(%ZR(x)) q:x=""  w "["_$zch_"] Building "_x_" ...",! zl $tr(x,"%","_")'
-
-    # Wipe SRCs as Nix is read-only and sets both .o and .m to the same mtime, so compiler tries to compile all the time, but cannot write
-    rm -f $out/dist/*.m $out/dist/utf8/*.m
-
-    # Also generate a single libyottadbutil.so to consolidate all system routines
-    libYdbUtil=libyottadbutil
-    isarmYdb=$(file $ydb_dist/yottadb | grep -wc "ARM" || true)
-    ldflags="-shared"
-    if [ "$isarmYdb" -eq 1 ] ; then
-      ldcmd="cc"  # Linux on ARM builds shared ELFs only using 'cc', not 'ld'
-    else
-      ldcmd="ld.gold"
-    fi
-    cd $out/dist
-    $ldcmd $ldflags -o $libYdbUtil.so *.o
-    ln -rs $libYdbUtil.so ../lib/$libYdbUtil-m.so
-    cd $out/dist/utf8
-    $ldcmd $ldflags -o $libYdbUtil.so *.o
-    ln -rs $libYdbUtil.so ../../lib/$libYdbUtil-utf8.so
-
-    # Default is UTF-8
-    cd $out/lib
-    ln -rs $libYdbUtil-utf8.so $libYdbUtil.so
-  '';
-
-  meta = with lib; {
-    description = "A proven Multi-Language NoSQL database engine";
-    homepage = "https://gitlab.com/YottaDB/DB/YDB";
-    license = licenses.agpl3;
-    maintainers = [ maintainers.ztmr ];
-    platforms = [ "aarch64-linux" "armv7l-linux" "armv6l-linux" "x86_64-linux" ];
+  r202 = callPackage ./build-from-source.nix {
+    ydbVersion   = "2.02";
+    ydbCommitRef = "6b6853170ca3b3bf71176d2802573d4410d83dad";  # r2.02 tag
+    ydbNixHash   = "sha256-CpwzEhkusyA5veiKzMdA7fZVDnpHKAeXR1ukcfVVazg=";
   };
 }
 
