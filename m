From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] glibcHeaders: init at 2.37-8
Date: Mon, 03 Jul 2023 03:04:16 +0000
Message-ID: <241208.patch.6783d6bfa1f9@nixpkgs.nixlore.dev>
In-Reply-To: <241208@nixpkgs.nixlore.dev>
References: <241208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241208/commits/6783d6bfa1f9370159b87ed0896519e77e2c6a8a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This expression allows to build the glibc headers without first
having built a targetPlatform compiler.  It is needed in order to
break the dependency cycle between glibc and libgcc:

1. glibc must have the exact path to libgcc embedded into it via
   user-defined-trusted-dirs; see nixpkgs commit
   7553d0fe29801938bcb280bb324b579ef9016aea.  This reference is not
   part of the ELF structure so we can't use `patchelf` to update it.

2. libgcc must be able to see the glibc headers in order to compile
   unwinder support.  Otherwise, it will deliberately `assert()`
   when a thread which has called `pthread_cleanup_push()` exits:

   https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=libgcc/unwind-dw2.c;h=d0afce7a9ea9f5b12a5a01ef1e940e1452b48cab;hb=HEAD#l1336

Unfortunately due to how GNU autoconf works, you can't *usually* get
the glibc headers without a targetPlatform compiler, because the
headers are partially generated based on autoconf results, and
autoconf is based on running the targetPlatform C compiler on
various inputs and seeing if they fail.

Fortunately the glibc developers are at least partially aware of
this being problematic, which is why they have avoided using any
targetPlatform-compiler-derived data when producing the
targetPlatform headers, and have provided the `--enable-hacker-mode`
flag for `./configure`, which runs just enough of the process to
allow `make install-headers` to work (but `make` certainly *won't*).
---
 pkgs/development/libraries/glibc/common.nix  |  2 +-
 pkgs/development/libraries/glibc/headers.nix | 50 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  4 ++
 3 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/glibc/headers.nix

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index f98c0eb1c348..5566b1248982 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -218,7 +218,7 @@ stdenv.mkDerivation ({
 
     configureScript="`pwd`/../$sourceRoot/configure"
 
-    ${lib.optionalString (stdenv.cc.libc != null)
+    ${lib.optionalString (stdenv.cc.libc or null != null)
       ''makeFlags="$makeFlags BUILD_LDFLAGS=-Wl,-rpath,${stdenv.cc.libc}/lib OBJDUMP=${stdenv.cc.bintools.bintools}/bin/objdump"''
     }
 
diff --git a/pkgs/development/libraries/glibc/headers.nix b/pkgs/development/libraries/glibc/headers.nix
new file mode 100644
index 000000000000..fcd6f3474fb6
--- /dev/null
+++ b/pkgs/development/libraries/glibc/headers.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, callPackage
+, linuxHeaders ? null
+, withLinuxHeaders ? true
+, profilingLibraries ? false
+, withGd ? false
+, withLibcrypt? false
+}:
+
+(callPackage ./common.nix {
+  inherit stdenv;
+} {
+  inherit withLinuxHeaders withGd profilingLibraries withLibcrypt;
+  pname = "glibc-headers";
+}).overrideAttrs(previousAttrs: {
+
+  configureFlags = previousAttrs.configureFlags ++ [
+    # From https://sourceware.org/legacy-ml/libc-alpha/2003-11/msg00044.html
+    "--enable-hacker-mode"
+    "--disable-sanity-checks"
+  ];
+
+  dontBuild = true;
+  makeFlags = [  ];
+
+  installFlags = previousAttrs.installFlags ++ [
+    "cross-compiling=yes"
+  ];
+  installTargets = [
+    "install-headers"
+  ];
+
+  # deliberately clobber `moveToOutput getent`
+  postInstall = ''
+    cp ../$sourceRoot/include/gnu/stubs.h $dev/include/gnu/stubs.h
+    (cd $dev/include && ln -sv $(ls -d ${lib.getDev linuxHeaders}/include/* | grep -v scsi\$) .)
+  '';
+
+  outputs = [ "dev" "out" ];
+
+  meta = (previousAttrs.meta or {}) // {
+    description = "The GNU C Library, target platform headers only";
+    longDescription = ''
+      This package contains the glibc headers, built without using a
+      target-platform compiler.  It breaks the circular dependency
+      between the target platform compiler and glibc's headers.
+    '';
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f617ac74bdb7..9b5cb24cc115 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21012,6 +21012,10 @@ with pkgs;
     stdenv = gccCrossLibcStdenv; # doesn't compile without gcc
   };
 
+  glibcHeaders = callPackage ../development/libraries/glibc/headers.nix {
+    stdenv = stdenvNoCC;
+  };
+
   muslCross = musl.override {
     stdenv = crossLibcStdenv;
   };
