From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] months of work
Date: Tue, 12 Sep 2023 18:29:13 +0000
Message-ID: <254801.patch.d9cdc1b925e9@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/d9cdc1b925e938e9ab7bb38e8f1ea59f46c63250
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/bsd/freebsd/bmake-minimal.nix |  3 ++
 pkgs/os-specific/bsd/freebsd/bmake.nix        |  3 ++
 pkgs/os-specific/bsd/freebsd/cp.nix           |  9 ++++
 pkgs/os-specific/bsd/freebsd/default.nix      | 52 +++++++++----------
 pkgs/os-specific/bsd/freebsd/libc.nix         | 29 +++++------
 pkgs/os-specific/bsd/freebsd/libcxx.nix       | 13 +++++
 pkgs/os-specific/bsd/freebsd/libcxxrt.nix     |  8 +++
 .../bootstrap-files/bootstrapFiles.nix        | 27 ++++++++--
 .../freebsd/generate-bootstrap-files.sh       |  9 +++-
 9 files changed, 106 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/libcxx.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libcxxrt.nix

diff --git a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
index e7312c5275d6..295e24e2d1bd 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
@@ -18,6 +18,9 @@ mkDerivation rec {
     substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
       --replace '-Wl,--fatal-warnings' "" \
       --replace '-Wl,--warn-shared-textrel' ""
+  '' + lib.optionalString stdenv.targetPlatform.isFreeBSD ''
+    substituteInPlace $BSDSRCDIR/share/mk/local.sys.dirdeps.env.mk \
+      --replace 'MK_host_egacy= yes' 'MK_host_egacy= no'
   '';
 
   buildPhase = ''
diff --git a/pkgs/os-specific/bsd/freebsd/bmake.nix b/pkgs/os-specific/bsd/freebsd/bmake.nix
index 36eb4af05817..b1ea8859501b 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake.nix
@@ -11,6 +11,9 @@ mkDerivation {
     substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
       --replace '-Wl,--fatal-warnings' "" \
       --replace '-Wl,--warn-shared-textrel' ""
+  '' + lib.optionalString stdenv.targetPlatform.isFreeBSD ''
+    substituteInPlace $BSDSRCDIR/share/mk/local.sys.dirdeps.env.mk \
+      --replace 'MK_host_egacy= yes' 'MK_host_egacy= no'
   '';
   #postInstall = ''
   #  make -C $BSDSRCDIR/share/mk FILESDIR=$out/share/mk install
diff --git a/pkgs/os-specific/bsd/freebsd/cp.nix b/pkgs/os-specific/bsd/freebsd/cp.nix
index e681a8a3b4b3..f771d9164aa7 100644
--- a/pkgs/os-specific/bsd/freebsd/cp.nix
+++ b/pkgs/os-specific/bsd/freebsd/cp.nix
@@ -1,4 +1,13 @@
 { mkDerivation, ...}:
 mkDerivation {
   path = "bin/cp";
+  NIX_DEBUG = 1;
+
+  extraPaths = [
+    "sys"
+  ];
+
+  postPatch = ''
+    substituteInPlace $BSDSRCDIR/bin/cp/Makefile --replace 'tests' ""
+  '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 921fa53818c6..7749acc61516 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -1,25 +1,23 @@
 { stdenv, crossLibcStdenv, lib, newScope, buildPackages, pkgsBuildBuild, pkgsHostHost, makeSetupHook, ... }:
-let ee = { inherit crossLibcStdenv buildPackages pkgsBuildBuild; };
-    buildPackages' = buildPackages;
-in
 lib.makeScope newScope (self: with self; {
-  inherit stdenv ee;
-  compatIsNeeded = !stdenv.hostPlatform.isFreeBSD;
+  inherit stdenv;
+  compatIsNeeded = !self.stdenv.hostPlatform.isFreeBSD;
 
   # build a self which is parameterized with whatever the targeted version is
   # so e.g. pkgsCross.x86_64-freebsd14.freebsd.buildFreebsd will get you freebsd.packages14
-  buildFreebsd = self.overrideScope (_: _: { stdenv = pkgsBuildBuild.stdenv; ee = { buildPackages = buildPackages'; }; compatIsNeeded = !buildPackages'.stdenv.buildPlatform.isFreeBSD; });
+  buildFreebsd = buildPackages.freebsd.overrideScope (_: _: { inherit hostVersion; });
+  #buildFreebsd = self.overrideScope (_: _: { stdenv = buildPackages.stdenv; inherit hostVersion hostArchBsd; });
   packages13 = self.overrideScope (_: _: { hostVersion = "freebsd13"; });
   packages14 = self.overrideScope (_: _: { hostVersion = "freebsd14"; });
 
-  hostVersion = ''${stdenv.hostPlatform.parsed.kernel.name}${builtins.toString (stdenv.hostPlatform.parsed.kernel.version or "")}'';
+  hostVersion = ''${self.stdenv.hostPlatform.parsed.kernel.name}${builtins.toString (self.stdenv.hostPlatform.parsed.kernel.version or "")}'';
   hostArchBsd = {
     x86_64 = "amd64";
     aarch64 = "arm64";
     i486 = "i386";
     i586 = "i386";
     i686 = "i386";
-  }.${stdenv.hostPlatform.parsed.cpu.name} or stdenv.hostPlatform.parsed.cpu.name;
+  }.${self.stdenv.hostPlatform.parsed.cpu.name} or self.stdenv.hostPlatform.parsed.cpu.name;
 
   patchesRoot = ./patches/${hostVersion};
 
@@ -27,27 +25,29 @@ lib.makeScope newScope (self: with self; {
     name = "freebsd-setup-hook";
   } ./setup-hook.sh;
 
-  makeSource = callPackage ./source.nix ee;
+  makeSource = callPackage ./source.nix {};
   compatIfNeeded = lib.optional compatIsNeeded compat;
   source = makeSource hostVersion;
-  mkDerivation = callPackage ./make-derivation.nix ee;
-  compat = callPackage ./compat.nix ee // { stdenv = pkgsHostHost.stdenv; };
-  bmake = callPackage ./bmake.nix ee;
-  makeMinimal = callPackage ./bmake-minimal.nix ee;
-  install = callPackage ./install.nix ee;
-  mtree = callPackage ./mtree.nix ee;
-  mknod = callPackage ./mknod.nix ee;
-  libnetbsd = callPackage ./libnetbsd.nix ee;
-  tsort = callPackage ./tsort.nix ee;
-  lorder = callPackage ./lorder.nix ee;
-  rpcgen = callPackage ./rpcgen.nix ee;
-  gencat = callPackage ./gencat.nix ee;
-  libmd = callPackage ../../../development/libraries/libmd { };
-  cp = callPackage ./cp.nix ee;
+  mkDerivation = callPackage ./make-derivation.nix {};
+  compat = callPackage ./compat.nix { stdenv = pkgsHostHost.stdenv; };
+  bmake = callPackage ./bmake.nix {};
+  makeMinimal = callPackage ./bmake-minimal.nix {};
+  install = callPackage ./install.nix {};
+  mtree = callPackage ./mtree.nix {};
+  mknod = callPackage ./mknod.nix {};
+  libnetbsd = callPackage ./libnetbsd.nix {};
+  tsort = callPackage ./tsort.nix {};
+  lorder = callPackage ./lorder.nix {};
+  rpcgen = callPackage ./rpcgen.nix {};
+  gencat = callPackage ./gencat.nix {};
+  libmd = callPackage ../../../development/libraries/libmd {};
+  cp = callPackage ./cp.nix {};
 
-  include = callPackage ./include.nix ee;
-  csu = callPackage ./csu.nix ee;
-  libc = callPackage ./libc.nix ee;
+  include = callPackage ./include.nix {};
+  csu = callPackage ./csu.nix {};
+  libc = callPackage ./libc.nix {};
+  libcxx = callPackage ./libcxx.nix {};
+  libcxxrt = callPackage ./libcxxrt.nix {};
 
   # Wrap NetBSD's install
   install-wrapper = builtins.readFile ./install-wrapper.sh;
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index f644785f84ec..5281cda894c5 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -42,14 +42,15 @@ mkDerivation rec {
     "lib/libcrypt"
     "lib/libmd"
     "sys/crypto/sha2"
+    "sys/crypto/skein"
 
     # libgcc and friends
-    "lib/libgcc_eh"
-    "lib/libgcc_s"
-    "contrib/llvm-project/compiler-rt"
-    "contrib/llvm-project/libunwind"
-    "contrib/llvm-project/libcxx"
-    "lib/libcompiler_rt"
+    #"lib/libgcc_eh"
+    #"lib/libgcc_s"
+    #"contrib/llvm-project/compiler-rt"
+    #"contrib/llvm-project/libunwind"
+    #"contrib/llvm-project/libcxx"
+    #"lib/libcompiler_rt"
   ];
 
   patches = [
@@ -118,21 +119,17 @@ mkDerivation rec {
 
     sed -i -e 's| [^ ]*/libc_nonshared.a||' $out/lib/libc.so
 
-    mkdir $BSDSRCDIR/lib/libcompiler_rt/i386
-    make -C $BSDSRCDIR/lib/libcompiler_rt $makeFlags
-    make -C $BSDSRCDIR/lib/libcompiler_rt $makeFlags install
-
-    make -C $BSDSRCDIR/lib/libgcc_eh $makeFlags
-    make -C $BSDSRCDIR/lib/libgcc_eh $makeFlags install
-
-    mkdir $BSDSRCDIR/lib/libgcc_s/i386
-    make -C $BSDSRCDIR/lib/libgcc_s $makeFlags
-    make -C $BSDSRCDIR/lib/libgcc_s $makeFlags install
+    $CC -nodefaultlibs -lgcc -shared -o $out/lib/libgcc_s.so
+    $AR r $out/lib/libgcc_eh.a  # experimental
 
     NIX_CFLAGS_COMPILE+=" -B$out/lib"
     NIX_CFLAGS_COMPILE+=" -I$out/include"
     NIX_LDFLAGS+=" -L$out/lib"
 
+    mkdir $BSDSRCDIR/lib/libmd/sys
+    make -C $BSDSRCDIR/lib/libmd $makeFlags
+    make -C $BSDSRCDIR/lib/libmd $makeFlags install
+
     make -C $BSDSRCDIR/lib/libthr $makeFlags
     make -C $BSDSRCDIR/lib/libthr $makeFlags install
 
diff --git a/pkgs/os-specific/bsd/freebsd/libcxx.nix b/pkgs/os-specific/bsd/freebsd/libcxx.nix
new file mode 100644
index 000000000000..0d5bb15ade8f
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libcxx.nix
@@ -0,0 +1,13 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  pname = "libcxx";
+  path = "lib/libc++";
+  extraPaths = [
+    "contrib/llvm-project/libcxx"
+    "contrib/libcxxrt"
+  ];
+  preBuild = ''
+    mkdir $BSDSRCDIR/lib/libc++/filesystem
+    mkdir $BSDSRCDIR/lib/libc++/ryu
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libcxxrt.nix b/pkgs/os-specific/bsd/freebsd/libcxxrt.nix
new file mode 100644
index 000000000000..37d79bb4f2a4
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libcxxrt.nix
@@ -0,0 +1,8 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  pname = "libcxxrt";
+  path = "lib/libcxxrt";
+  extraPaths = [
+    "contrib/libcxxrt"
+  ];
+}
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
index f3cdd0f31a8e..ab5834b4c7dc 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -7,8 +7,10 @@ let
   static = import ./static.nix { inherit stdenvAdapters pkgs; };
 in
   tar-all "${system}-bootstrap-files.tar.xz" ([
+    # static programs
     static.patchelf
   ] ++ (with pkgs; [
+    # dynamic programs
     bash
     patch
     diffutils
@@ -24,8 +26,13 @@ in
     xz
     binutils-unwrapped
     llvmPackages_16.clang-unwrapped
+    (runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${freebsd.cp}/bin/cp $out/bin/bsdcp")
 
+    # dynamic libraries
     freebsd.libc
+    #freebsd.libcxx
+    #freebsd.libcxxrt
+    libcxxrt
     libiconv
     zlib
     libxml2
@@ -34,10 +41,24 @@ in
     ncurses
     readline
     llvmPackages_16.libllvm
-    llvmPackages_16.libcxx
-    llvmPackages_16.libcxxabi
-    llvmPackages_12.libunwind
     (lib.getLib bzip2)
     (lib.getLib llvmPackages_16.clang-unwrapped)
     (lib.getLib llvmPackages_16.libllvm)
+    (lib.getLib llvmPackages_16.libcxx)
+    (lib.getLib llvmPackages_16.libcxxabi)
+    (lib.getLib llvmPackages_16.libunwind)
+    (lib.getLib llvmPackages_16.compiler-rt)
+
+    # headers
+    (lib.getDev libiconv)
+    (lib.getDev zlib)
+    (lib.getDev libxml2)
+    (lib.getDev pcre2)
+    (lib.getDev libffi)
+    (lib.getDev ncurses)
+    (lib.getDev readline)
+    (lib.getDev bzip2)
+    (lib.getDev llvmPackages_16.libcxx)
+    (lib.getDev llvmPackages_16.libcxxabi)
+    (lib.getDev llvmPackages_16.compiler-rt)
 ]))) {})
diff --git a/pkgs/stdenv/freebsd/generate-bootstrap-files.sh b/pkgs/stdenv/freebsd/generate-bootstrap-files.sh
index 845b3544c1ba..95728f55d0f4 100755
--- a/pkgs/stdenv/freebsd/generate-bootstrap-files.sh
+++ b/pkgs/stdenv/freebsd/generate-bootstrap-files.sh
@@ -4,11 +4,12 @@ URL_BASE="${1-http://localhost:8000}"
 OUT_DIR="${2-.}"
 SELF_DIRNAME="$(dirname $(realpath $0))"
 export NIX_PATH="$SELF_DIRNAME/../../../.."
+TMPCFG="$(mktemp)"
 
 for PLATFORM in x86_64-freebsd14; do
     echo "    ${PLATFORM} = {"
     for PROGRAM in bash mkdir tar unxz chmod bootstrapFiles; do
-    STORE_PATH="$(nix-build --quiet --no-out-link --argstr system ${PLATFORM} ${SELF_DIRNAME}/bootstrap-files/${PROGRAM}.nix)"
+    STORE_PATH="$(nix-build -K --no-out-link --argstr system ${PLATFORM} ${SELF_DIRNAME}/bootstrap-files/${PROGRAM}.nix --show-trace)"
     BASENAME="$(basename $STORE_PATH)"
     if [[ "$PROGRAM" = "bootstrapFiles" ]]; then
         HASH="$(nix-hash --type sha256 --to-sri $(sha256sum $STORE_PATH | awk '{ print $1 }'))"
@@ -22,4 +23,8 @@ for PLATFORM in x86_64-freebsd14; do
     echo "      };"
     done
     echo "    };"
-done
+done >$TMPCFG
+
+echo 'Done! Please copy the following into nixpkgs/pkgs/stdenv/freebsd/default.nix:'
+cat $TMPCFG
+rm -f $TMPCFG
