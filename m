From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] setup-hooks: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:14 +0000
Message-ID: <146601.patch.3d2abfd71290@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/3d2abfd7129095318d83cecd7a8f9538c8c7e4c4
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/build-support/setup-hooks/audit-tmpdir.sh                  | 1 +
 pkgs/build-support/setup-hooks/compress-man-pages.sh            | 1 +
 .../setup-hooks/enable-coverage-instrumentation.sh              | 2 ++
 pkgs/build-support/setup-hooks/find-xml-catalogs.sh             | 1 +
 pkgs/build-support/setup-hooks/keep-build-tree.sh               | 2 ++
 pkgs/build-support/setup-hooks/ld-is-cc-hook.sh                 | 1 +
 pkgs/build-support/setup-hooks/make-coverage-analysis-report.sh | 2 ++
 pkgs/build-support/setup-hooks/make-symlinks-relative.sh        | 2 ++
 pkgs/build-support/setup-hooks/make-wrapper.sh                  | 1 +
 pkgs/build-support/setup-hooks/move-docs.sh                     | 1 +
 pkgs/build-support/setup-hooks/move-lib64.sh                    | 1 +
 pkgs/build-support/setup-hooks/move-sbin.sh                     | 1 +
 pkgs/build-support/setup-hooks/multiple-outputs.sh              | 1 +
 pkgs/build-support/setup-hooks/patch-shebangs.sh                | 1 +
 pkgs/build-support/setup-hooks/prune-libtool-files.sh           | 1 +
 pkgs/build-support/setup-hooks/reproducible-builds.sh           | 1 +
 pkgs/build-support/setup-hooks/role.bash                        | 2 ++
 pkgs/build-support/setup-hooks/separate-debug-info.sh           | 1 +
 .../setup-hooks/set-source-date-epoch-to-latest.sh              | 1 +
 pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh         | 1 +
 pkgs/build-support/setup-hooks/strip.sh                         | 1 +
 .../setup-hooks/update-autotools-gnu-config-scripts.sh          | 2 ++
 pkgs/build-support/setup-hooks/use-old-cxx-abi.sh               | 1 +
 pkgs/build-support/setup-hooks/validate-pkg-config.sh           | 1 +
 pkgs/build-support/setup-hooks/win-dll-link.sh                  | 2 ++
 pkgs/by-name/br/breakpointHookCntr/breakpoint-hook.sh           | 1 +
 pkgs/by-name/di/dieHook/die.sh                                  | 1 +
 pkgs/by-name/fi/fixDarwinDylibNames/fix-darwin-dylib-names.sh   | 1 +
 pkgs/by-name/go/gogUnpackHook/gog-unpack.sh                     | 1 +
 pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh          | 1 +
 30 files changed, 37 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/audit-tmpdir.sh b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
index 25fe203f813b..027ba859ec4a 100644
--- a/pkgs/build-support/setup-hooks/audit-tmpdir.sh
+++ b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Check whether RPATHs or wrapper scripts contain references to
 # $TMPDIR. This is a serious security bug because it allows any user
 # to inject files into search paths of other users' processes.
diff --git a/pkgs/build-support/setup-hooks/compress-man-pages.sh b/pkgs/build-support/setup-hooks/compress-man-pages.sh
index 77b2eb2d83fa..526ba3057430 100644
--- a/pkgs/build-support/setup-hooks/compress-man-pages.sh
+++ b/pkgs/build-support/setup-hooks/compress-man-pages.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 fixupOutputHooks+=('if [ -z "${dontGzipMan-}" ]; then compressManPages "$prefix"; fi')
 
 compressManPages() {
diff --git a/pkgs/build-support/setup-hooks/enable-coverage-instrumentation.sh b/pkgs/build-support/setup-hooks/enable-coverage-instrumentation.sh
index 61e9ed5705f4..dd4ee937e40b 100644
--- a/pkgs/build-support/setup-hooks/enable-coverage-instrumentation.sh
+++ b/pkgs/build-support/setup-hooks/enable-coverage-instrumentation.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 appendToVar postPhases cleanupBuildDir
 
 # Force GCC to build with coverage instrumentation.  Also disable
diff --git a/pkgs/build-support/setup-hooks/find-xml-catalogs.sh b/pkgs/build-support/setup-hooks/find-xml-catalogs.sh
index f446a6f27fd9..848170b7dbab 100644
--- a/pkgs/build-support/setup-hooks/find-xml-catalogs.sh
+++ b/pkgs/build-support/setup-hooks/find-xml-catalogs.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 addXMLCatalogs () {
     local d i
     # ‘xml/dtd’ and ‘xml/xsl’ are deprecated. Catalogs should be
diff --git a/pkgs/build-support/setup-hooks/keep-build-tree.sh b/pkgs/build-support/setup-hooks/keep-build-tree.sh
index 653149bdf26f..1171fc6c274e 100644
--- a/pkgs/build-support/setup-hooks/keep-build-tree.sh
+++ b/pkgs/build-support/setup-hooks/keep-build-tree.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 appendToVar prePhases moveBuildDir
 
 moveBuildDir() {
diff --git a/pkgs/build-support/setup-hooks/ld-is-cc-hook.sh b/pkgs/build-support/setup-hooks/ld-is-cc-hook.sh
index b53e184b0956..761d0c8622e3 100644
--- a/pkgs/build-support/setup-hooks/ld-is-cc-hook.sh
+++ b/pkgs/build-support/setup-hooks/ld-is-cc-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 ld-is-cc-hook() {
     LD=$CC
 }
diff --git a/pkgs/build-support/setup-hooks/make-coverage-analysis-report.sh b/pkgs/build-support/setup-hooks/make-coverage-analysis-report.sh
index d6a03019dc51..fdf1f7ce887e 100644
--- a/pkgs/build-support/setup-hooks/make-coverage-analysis-report.sh
+++ b/pkgs/build-support/setup-hooks/make-coverage-analysis-report.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 appendToVar postPhases coverageReportPhase
 
 coverageReportPhase() {
diff --git a/pkgs/build-support/setup-hooks/make-symlinks-relative.sh b/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
index 478543afed11..7c4725ed7c1d 100644
--- a/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
+++ b/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 # symlinks are often created in postFixup
 # don't use fixupOutputHooks, it is before postFixup
 if [[ -z "${dontRewriteSymlinks-}" ]]; then
diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 444b957bbec1..a37fbd8b1db9 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Assert that FILE exists and is executable
 #
 # assertExecutable FILE
diff --git a/pkgs/build-support/setup-hooks/move-docs.sh b/pkgs/build-support/setup-hooks/move-docs.sh
index 3f961155d201..883e4360aaeb 100644
--- a/pkgs/build-support/setup-hooks/move-docs.sh
+++ b/pkgs/build-support/setup-hooks/move-docs.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # This setup hook moves $out/{man,doc,info} to $out/share.
 
 preFixupHooks+=(_moveToShare)
diff --git a/pkgs/build-support/setup-hooks/move-lib64.sh b/pkgs/build-support/setup-hooks/move-lib64.sh
index 9517af797323..6d94fcad3800 100644
--- a/pkgs/build-support/setup-hooks/move-lib64.sh
+++ b/pkgs/build-support/setup-hooks/move-lib64.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # This setup hook, for each output, moves everything in $output/lib64
 # to $output/lib, and replaces $output/lib64 with a symlink to
 # $output/lib. The rationale is that lib64 directories are unnecessary
diff --git a/pkgs/build-support/setup-hooks/move-sbin.sh b/pkgs/build-support/setup-hooks/move-sbin.sh
index 1c0c4dc9f2d9..8ca0b7734458 100644
--- a/pkgs/build-support/setup-hooks/move-sbin.sh
+++ b/pkgs/build-support/setup-hooks/move-sbin.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # This setup hook, for each output, moves everything in $output/sbin
 # to $output/bin, and replaces $output/sbin with a symlink to
 # $output/bin.
diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index b744550ea350..69abdf81a40d 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # The base package for automatic multiple-output splitting. Used in stdenv as well.
 preConfigureHooks+=(_multioutConfig)
 preFixupHooks+=(_multioutDocs)
diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 5bd1f5078ad0..dea2de1d6cf0 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # This setup hook causes the fixup phase to rewrite all script
 # interpreter file names (`#!  /path') to paths found in $PATH.  E.g.,
 # /bin/sh will be rewritten to /nix/store/<hash>-some-bash/bin/sh.
diff --git a/pkgs/build-support/setup-hooks/prune-libtool-files.sh b/pkgs/build-support/setup-hooks/prune-libtool-files.sh
index 0ec56549645c..1907533e302a 100644
--- a/pkgs/build-support/setup-hooks/prune-libtool-files.sh
+++ b/pkgs/build-support/setup-hooks/prune-libtool-files.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Clear dependency_libs in libtool files for shared libraries.
 
 # Shared libraries already encode their dependencies with locations.  .la
diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
index 5e27ce8a25fe..296ca18fcb09 100644
--- a/pkgs/build-support/setup-hooks/reproducible-builds.sh
+++ b/pkgs/build-support/setup-hooks/reproducible-builds.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Use the last part of the out path as hash input for the build.
 # This should ensure that it is deterministic across rebuilds of the same
 # derivation and not easily collide with other builds.
diff --git a/pkgs/build-support/setup-hooks/role.bash b/pkgs/build-support/setup-hooks/role.bash
index bfd6b61f0aed..be217137de37 100644
--- a/pkgs/build-support/setup-hooks/role.bash
+++ b/pkgs/build-support/setup-hooks/role.bash
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 # Since the same derivation can be depended on in multiple ways, we need to
 # accumulate *each* role (i.e. host and target platforms relative the depending
 # derivation) in which the derivation is used.
diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
index 32c9b1a2cba6..7ad4683926c8 100644
--- a/pkgs/build-support/setup-hooks/separate-debug-info.sh
+++ b/pkgs/build-support/setup-hooks/separate-debug-info.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 export NIX_SET_BUILD_ID=1
 export NIX_LDFLAGS+=" --compress-debug-sections=zlib"
 export NIX_CFLAGS_COMPILE+=" -ggdb -Wa,--compress-debug-sections"
diff --git a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
index 51a130137c0c..8b6b24ae909f 100644
--- a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
+++ b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 updateSourceDateEpoch() {
     local path="$1"
     # Avoid passing option-looking directory to find. The example is diffoscope-269:
diff --git a/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh b/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
index 96bf48cf123a..63354cc9a18d 100644
--- a/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
+++ b/pkgs/build-support/setup-hooks/setup-debug-info-dirs.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 setupDebugInfoDirs () {
     addToSearchPath NIX_DEBUG_INFO_DIRS $1/lib/debug
 }
diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index c0553c05ef99..fae33adcd89a 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # This setup hook strips libraries and executables in the fixup phase.
 
 fixupOutputHooks+=(_doStrip)
diff --git a/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh b/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh
index 0c5e1a81c7af..160faf36d938 100644
--- a/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh
+++ b/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 appendToVar preConfigurePhases updateAutotoolsGnuConfigScriptsPhase
 
 updateAutotoolsGnuConfigScriptsPhase() {
diff --git a/pkgs/build-support/setup-hooks/use-old-cxx-abi.sh b/pkgs/build-support/setup-hooks/use-old-cxx-abi.sh
index 53335d7a9a7a..8956ef2788a0 100644
--- a/pkgs/build-support/setup-hooks/use-old-cxx-abi.sh
+++ b/pkgs/build-support/setup-hooks/use-old-cxx-abi.sh
@@ -1 +1,2 @@
+# shellcheck shell=bash
 export NIX_CFLAGS_COMPILE+=" -D_GLIBCXX_USE_CXX11_ABI=0"
diff --git a/pkgs/build-support/setup-hooks/validate-pkg-config.sh b/pkgs/build-support/setup-hooks/validate-pkg-config.sh
index c212a1f5301a..2e486bfc41d0 100644
--- a/pkgs/build-support/setup-hooks/validate-pkg-config.sh
+++ b/pkgs/build-support/setup-hooks/validate-pkg-config.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # This setup hook validates each pkgconfig file in each output.
 
 fixupOutputHooks+=(_validatePkgConfig)
diff --git a/pkgs/build-support/setup-hooks/win-dll-link.sh b/pkgs/build-support/setup-hooks/win-dll-link.sh
index 2c63dbfb217c..a8ab0b7b27f1 100644
--- a/pkgs/build-support/setup-hooks/win-dll-link.sh
+++ b/pkgs/build-support/setup-hooks/win-dll-link.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 fixupOutputHooks+=(_linkDLLs)
 
 addEnvHooks "$targetOffset" linkDLLGetFolders
diff --git a/pkgs/by-name/br/breakpointHookCntr/breakpoint-hook.sh b/pkgs/by-name/br/breakpointHookCntr/breakpoint-hook.sh
index 6bef786ac3ac..c6742bf43abc 100644
--- a/pkgs/by-name/br/breakpointHookCntr/breakpoint-hook.sh
+++ b/pkgs/by-name/br/breakpointHookCntr/breakpoint-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 breakpointHook() {
     local red='\033[0;31m'
     local no_color='\033[0m'
diff --git a/pkgs/by-name/di/dieHook/die.sh b/pkgs/by-name/di/dieHook/die.sh
index 0db41e030f4c..d5d59cf8e369 100644
--- a/pkgs/by-name/di/dieHook/die.sh
+++ b/pkgs/by-name/di/dieHook/die.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Exit with backtrace and error message
 #
 # Usage: die "Error message"
diff --git a/pkgs/by-name/fi/fixDarwinDylibNames/fix-darwin-dylib-names.sh b/pkgs/by-name/fi/fixDarwinDylibNames/fix-darwin-dylib-names.sh
index 0b03460eacb6..a36b0d32d000 100644
--- a/pkgs/by-name/fi/fixDarwinDylibNames/fix-darwin-dylib-names.sh
+++ b/pkgs/by-name/fi/fixDarwinDylibNames/fix-darwin-dylib-names.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # On macOS, binaries refer to dynamic library dependencies using
 # either relative paths (e.g. "libicudata.dylib", searched relative to
 # $DYLD_LIBRARY_PATH) or absolute paths
diff --git a/pkgs/by-name/go/gogUnpackHook/gog-unpack.sh b/pkgs/by-name/go/gogUnpackHook/gog-unpack.sh
index 559b543fadfc..2fdb7eb108f5 100644
--- a/pkgs/by-name/go/gogUnpackHook/gog-unpack.sh
+++ b/pkgs/by-name/go/gogUnpackHook/gog-unpack.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 unpackPhase="unpackGog"
 
 unpackGog() {
diff --git a/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh b/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh
index 445fa56d61de..12beb53d1aab 100644
--- a/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh
+++ b/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # This setup hook adds every JAR in the share/java subdirectories of
 # the build inputs to $CLASSPATH.
 
