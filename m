From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm_12: fix cross
Date: Thu, 01 Jul 2021 14:24:01 +0000
Message-ID: <128888.patch.90995a9bb3be@nixpkgs.nixlore.dev>
In-Reply-To: <128888@nixpkgs.nixlore.dev>
References: <128888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128888/commits/90995a9bb3beffd57b9214d06a64498030851f6a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the linker would be asked to link llvm-config (which is
built for the build system*) against the host system's ncurses, by
absolute path, resulting in a failed build.  I've added a patch to fix
LLVM and have it link against the appropriate curses library by name
instead, so that it'll use the normal Nixpkgs logic for library
discovery.

But unfortunately, that's not the whole story, because I couldn't get
the linker to actually look in the right place using normal Nixpkgs
ways of specifying dependencies.  The build cc wrapper doesn't add the
-L flag for the build ncurses if it's in nativeBuildInputs of
pkgsBuildBuild.  So in addition to my LLVM patch, I've also had to use
the rather obscure platform-specific NIX_LDFLAGS_* override variable,
to get the build system linker to look in the right place for ncurses.

* I'm using Nixpkgs/GNU terminology here, not LLVM terminology.
---
 .../compilers/llvm/12/llvm/default.nix        |  5 ++
 .../12/llvm/llvm-config-libtinfo-cross.patch  | 49 +++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/12/llvm/llvm-config-libtinfo-cross.patch

diff --git a/pkgs/development/compilers/llvm/12/llvm/default.nix b/pkgs/development/compilers/llvm/12/llvm/default.nix
index 8413f0f5745b..4a16d7517130 100644
--- a/pkgs/development/compilers/llvm/12/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/12/llvm/default.nix
@@ -48,6 +48,10 @@ in stdenv.mkDerivation (rec {
 
   outputs = [ "out" "lib" "dev" "python" ];
 
+  "NIX_LDFLAGS_${pkgsBuildBuild.stdenv.cc.bintools.suffixSalt}" = [
+    "-L${lib.getLib pkgsBuildBuild.ncurses}/lib"
+  ];
+
   nativeBuildInputs = [ cmake python3 ]
     ++ optionals enableManpages [ python3.pkgs.sphinx python3.pkgs.recommonmark ];
 
@@ -58,6 +62,7 @@ in stdenv.mkDerivation (rec {
 
   patches = [
     ./gnu-install-dirs.patch
+    ./llvm-config-libtinfo-cross.patch
     # On older CPUs (e.g. Hydra/wendy) we'd be getting an error in this test.
     (fetchpatch {
       name = "uops-CMOV16rm-noreg.diff";
diff --git a/pkgs/development/compilers/llvm/12/llvm/llvm-config-libtinfo-cross.patch b/pkgs/development/compilers/llvm/12/llvm/llvm-config-libtinfo-cross.patch
new file mode 100644
index 000000000000..dc0cc2ac7681
--- /dev/null
+++ b/pkgs/development/compilers/llvm/12/llvm/llvm-config-libtinfo-cross.patch
@@ -0,0 +1,49 @@
+From 6dbc1c9e2069d30e6e7c5d2f79e447b8b1090dd1 Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Thu, 1 Jul 2021 10:20:37 +0000
+Subject: [PATCH llvm] [CMake] Don't link to libtinfo by absolute path
+
+TERMINFO_LIB is the absolute path to the libtinfo library for the
+target system.  Since llvm-config is built for the host system, not
+the target, this would try to link llvm-config with the libtinfo for
+the wrong system.  Instead, just give the linker the name of the
+library, and let it figure it out, the same as for zlib.
+---
+ lib/Support/CMakeLists.txt | 7 +++++--
+ 1 file changed, 5 insertions(+), 2 deletions(-)
+
+diff --git a/lib/Support/CMakeLists.txt b/lib/Support/CMakeLists.txt
+index cdee11412eb5..d4f34b549e10 100644
+--- a/lib/Support/CMakeLists.txt
++++ b/lib/Support/CMakeLists.txt
+@@ -4,6 +4,10 @@ if(LLVM_ENABLE_ZLIB)
+   set(imported_libs ZLIB::ZLIB)
+ endif()
+ 
++if(LLVM_ENABLE_TERMINFO)
++  get_library_name(${TERMINFO_LIB} terminfo_library)
++endif()
++
+ if( MSVC OR MINGW )
+   # libuuid required for FOLDERID_Profile usage in lib/Support/Windows/Path.inc.
+   # advapi32 required for CryptAcquireContextW in lib/Support/Windows/Path.inc.
+@@ -24,7 +28,7 @@ elseif( CMAKE_HOST_UNIX )
+     set(system_libs ${system_libs} ${Backtrace_LIBFILE})
+   endif()
+   if( LLVM_ENABLE_TERMINFO )
+-    set(imported_libs ${imported_libs} "${TERMINFO_LIB}")
++    set(imported_libs ${imported_libs} "${terminfo_library}")
+   endif()
+   if( LLVM_ENABLE_THREADS AND (HAVE_LIBATOMIC OR HAVE_CXX_LIBATOMICS64) )
+     set(system_libs ${system_libs} atomic)
+@@ -249,7 +253,6 @@ if(LLVM_ENABLE_ZLIB)
+ endif()
+ 
+ if(LLVM_ENABLE_TERMINFO)
+-  get_library_name(${TERMINFO_LIB} terminfo_library)
+   set(llvm_system_libs ${llvm_system_libs} "${terminfo_library}")
+ endif()
+ 
+-- 
+2.31.1
+
