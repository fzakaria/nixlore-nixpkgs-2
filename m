From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] Boot 0 - cross
Date: Tue, 12 Sep 2023 18:29:11 +0000
Message-ID: <254801.patch.b6c644c0dc8e@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/b6c644c0dc8eebea4587df34326ec1726381bba2
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/16/libcxx/default.nix      |  4 +--
 pkgs/os-specific/bsd/freebsd/libc.nix         | 28 +++++++++++++++++--
 .../freebsd/rtld-no-force--lcompiler-rt.patch | 10 +++++++
 pkgs/shells/bash/5.nix                        |  2 ++
 .../bootstrap-files/bootstrapFiles.nix        |  9 +++++-
 pkgs/stdenv/freebsd/bootstrap-files/chmod.nix |  7 +++++
 .../freebsd/generate-bootstrap-files.sh       |  9 ++++--
 7 files changed, 62 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/rtld-no-force--lcompiler-rt.patch
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/chmod.nix

diff --git a/pkgs/development/compilers/llvm/16/libcxx/default.nix b/pkgs/development/compilers/llvm/16/libcxx/default.nix
index 78cd632024cd..e7a806c10492 100644
--- a/pkgs/development/compilers/llvm/16/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/16/libcxx/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, llvm_meta
 , monorepoSrc, runCommand
 , cmake, ninja, python3, fixDarwinDylibNames, version
-, cxxabi ? if stdenv.hostPlatform.isFreeBSD then libcxxrt else libcxxabi
-, libcxxabi, libcxxrt, libunwind
+, cxxabi ? libcxxabi
+, libcxxabi, libunwind
 , enableShared ? !stdenv.hostPlatform.isStatic
 
 # If headersOnly is true, the resulting package would only include the headers.
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index 16a747257692..f644785f84ec 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -29,6 +29,8 @@ mkDerivation rec {
     "lib/libthr"
     "lib/libthread_db"
     "libexec/rtld-elf"
+    "lib/csu/common/crtbrand.S"
+    "lib/csu/common/notes.h"
 
     # librpcsvc
     "lib/librpcsvc"
@@ -40,6 +42,14 @@ mkDerivation rec {
     "lib/libcrypt"
     "lib/libmd"
     "sys/crypto/sha2"
+
+    # libgcc and friends
+    "lib/libgcc_eh"
+    "lib/libgcc_s"
+    "contrib/llvm-project/compiler-rt"
+    "contrib/llvm-project/libunwind"
+    "contrib/llvm-project/libcxx"
+    "lib/libcompiler_rt"
   ];
 
   patches = [
@@ -48,6 +58,7 @@ mkDerivation rec {
 
     # Don't force -lcompiler-rt, we don't actually call it that
     ./libc-no-force--lcompiler-rt.patch
+    ./rtld-no-force--lcompiler-rt.patch
 
     # Fix extra include dir to get rpcsvc headers.
     ./librpcsvc-include-subdir.patch
@@ -107,8 +118,16 @@ mkDerivation rec {
 
     sed -i -e 's| [^ ]*/libc_nonshared.a||' $out/lib/libc.so
 
-    $CC -nodefaultlibs -lgcc -shared -o $out/lib/libgcc_s.so
-    $AR r $out/lib/libgcc_eh.a  # experimental
+    mkdir $BSDSRCDIR/lib/libcompiler_rt/i386
+    make -C $BSDSRCDIR/lib/libcompiler_rt $makeFlags
+    make -C $BSDSRCDIR/lib/libcompiler_rt $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libgcc_eh $makeFlags
+    make -C $BSDSRCDIR/lib/libgcc_eh $makeFlags install
+
+    mkdir $BSDSRCDIR/lib/libgcc_s/i386
+    make -C $BSDSRCDIR/lib/libgcc_s $makeFlags
+    make -C $BSDSRCDIR/lib/libgcc_s $makeFlags install
 
     NIX_CFLAGS_COMPILE+=" -B$out/lib"
     NIX_CFLAGS_COMPILE+=" -I$out/include"
@@ -131,6 +150,11 @@ mkDerivation rec {
 
     make -C $BSDSRCDIR/lib/libcrypt $makeFlags
     make -C $BSDSRCDIR/lib/libcrypt $makeFlags install
+
+    make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags
+    make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags install
+    rm -f $out/libexec/ld-elf.so.1
+    mv $out/bin/ld-elf.so.1 $out/libexec
   '';
 
   meta.platforms = lib.platforms.freebsd;
diff --git a/pkgs/os-specific/bsd/freebsd/rtld-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/rtld-no-force--lcompiler-rt.patch
new file mode 100644
index 000000000000..45f0d0c51eec
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/rtld-no-force--lcompiler-rt.patch
@@ -0,0 +1,10 @@
+--- a/libexec/rtld-elf/Makefile
++++ b/libexec/rtld-elf/Makefile
+@@ -86,7 +86,6 @@ 
+ 
+ # Some of the required math functions (div & mod) are implemented in
+ # libcompiler_rt on some architectures.
+-LIBADD+=	compiler_rt
+ 
+ .include <bsd.prog.mk>
+ ${PROG_FULL}:  ${VERSION_MAP}
diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index a026785c5015..509d899ddb46 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -89,6 +89,8 @@ stdenv.mkDerivation rec {
     "--disable-nls"
   ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
     "bash_cv_getenv_redef=no"
+  ] ++ lib.optionals (stdenv.hostPlatform.isFreeBSD && stdenv.buildPlatform != stdenv.hostPlatform) [
+    "bash_cv_dev_fd=absent"
   ];
 
   strictDeps = true;
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
index 534606df9177..f3cdd0f31a8e 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -2,7 +2,7 @@
 let
   pkgs = pkgsCross.${system};
   tar-all = name: pkgs: (runCommand name {} ''
-    tar -czf $out ${lib.concatStringsSep " " (lib.flatten (map (pkg: ["-C" pkg "."]) pkgs))}
+    tar -cJf $out ${lib.concatStringsSep " " (lib.flatten (map (pkg: ["-C" pkg "."]) pkgs))}
   '');
   static = import ./static.nix { inherit stdenvAdapters pkgs; };
 in
@@ -16,6 +16,7 @@ in
     findutils
     gnutar
     gawk
+    gnumake
     gnugrep
     gnused
     gzip
@@ -33,4 +34,10 @@ in
     ncurses
     readline
     llvmPackages_16.libllvm
+    llvmPackages_16.libcxx
+    llvmPackages_16.libcxxabi
+    llvmPackages_12.libunwind
+    (lib.getLib bzip2)
+    (lib.getLib llvmPackages_16.clang-unwrapped)
+    (lib.getLib llvmPackages_16.libllvm)
 ]))) {})
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/chmod.nix b/pkgs/stdenv/freebsd/bootstrap-files/chmod.nix
new file mode 100644
index 000000000000..98a9ee39d7fe
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/chmod.nix
@@ -0,0 +1,7 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  runCommand "${system}-chmod" {} "cp ${static.coreutils}/bin/chmod $out"
+) {})
diff --git a/pkgs/stdenv/freebsd/generate-bootstrap-files.sh b/pkgs/stdenv/freebsd/generate-bootstrap-files.sh
index 71733a6c4b19..845b3544c1ba 100755
--- a/pkgs/stdenv/freebsd/generate-bootstrap-files.sh
+++ b/pkgs/stdenv/freebsd/generate-bootstrap-files.sh
@@ -7,13 +7,18 @@ export NIX_PATH="$SELF_DIRNAME/../../../.."
 
 for PLATFORM in x86_64-freebsd14; do
     echo "    ${PLATFORM} = {"
-    for PROGRAM in bash mkdir tar unxz bootstrapFiles; do
+    for PROGRAM in bash mkdir tar unxz chmod bootstrapFiles; do
     STORE_PATH="$(nix-build --quiet --no-out-link --argstr system ${PLATFORM} ${SELF_DIRNAME}/bootstrap-files/${PROGRAM}.nix)"
     BASENAME="$(basename $STORE_PATH)"
+    if [[ "$PROGRAM" = "bootstrapFiles" ]]; then
+        HASH="$(nix-hash --type sha256 --to-sri $(sha256sum $STORE_PATH | awk '{ print $1 }'))"
+    else
+        HASH="$(nix-hash --type sha256 --sri $STORE_PATH)"
+    fi
     ln -sf "${STORE_PATH}" "${OUT_DIR}/${BASENAME}"
     echo "      ${PROGRAM} = {"
     echo "        url = \"${URL_BASE}/${BASENAME}\";"
-    echo "        hash = \"$(nix-hash --type sha256 --sri "$STORE_PATH")\";"
+    echo "        hash = \"$HASH\";"
     echo "      };"
     done
     echo "    };"
