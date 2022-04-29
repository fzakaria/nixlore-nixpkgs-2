From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Fri, 29 Apr 2022 06:21:04 +0000
Message-ID: <170857.patch.14af95e466df@nixpkgs.nixlore.dev>
In-Reply-To: <170857@nixpkgs.nixlore.dev>
References: <170857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170857/commits/14af95e466dfd84676724a17ce4ba4d693fee7f5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit causes powerpc*-*-gnu to be configured with 64-bit
IEEE-compliant `long double` (the same as ordinary `double`) rather
than the nonstandard, non-IEEE "IBM double" format from AIX.  Support
for using only IEEE 128-bit doubles in glibc is not yet ready.

This resolves several package test failures caused by weird
nonstandard floating-point semantics.  It also eliminates a lot of
difficulties that arise when using glibc-linked tools to compile for
musl-libc and vice versa.

There is a long comment included in gcc/common/platform-flags.nix
explaining the situation and the reasoning.
---
 .../compilers/gcc/common/platform-flags.nix   | 46 +++++++++++++++++--
 pkgs/stdenv/adapters.nix                      |  5 ++
 pkgs/stdenv/linux/default.nix                 | 10 +++-
 3 files changed, 56 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/platform-flags.nix b/pkgs/development/compilers/gcc/common/platform-flags.nix
index bd5a72f96036..f53457325204 100644
--- a/pkgs/development/compilers/gcc/common/platform-flags.nix
+++ b/pkgs/development/compilers/gcc/common/platform-flags.nix
@@ -10,7 +10,47 @@ in lib.concatLists [
   (lib.optional (p ? fpu) "--with-fpu=${p.fpu}")
   (lib.optional (p ? float) "--with-float=${p.float}")
   (lib.optional (p ? mode) "--with-mode=${p.mode}")
-  (lib.optional
-    (let tp = targetPlatform; in tp.isPower && tp.libc == "glibc" && tp.is64bit)
-    "--with-long-double-128")
+
+  # The powerpc64 ABI has an IBM-specific, non-IEEE "long double" type
+  # which causes many some test failures.  GCC and glibc have been
+  # working on migrating to 128-bit IEEE long doubles using a complex
+  # "fat binary" scheme that avoids having a new multiarch tuple.
+  # Progress with this scheme has been exceptionally slow: Fedora has
+  # been trying to "flip the switch" since Fedora 31 without success.
+  #
+  # As of version 2.34 glibc refuses to build using *only* the IEEE
+  # standard long-double type, and implementation of the "fat binary"
+  # scheme to support both IEEE and IBM long doubles simultaneously is
+  # troublesome and unreliable.  Therefore, we use the same approach
+  # with glibc that musl uses: simply have `long double` be the same
+  # size as `double`: 64 bits.  This is already the case on
+  # aarch64-darwin, 32-bit ARM, 32-bit MIPS, and Microsoft's C/C++
+  # compiler for both 64-bit ARM and 32-bit x86, so it is
+  # well-supported by the build scripts for essentially everything in
+  # nixpkgs.
+  #
+  # Musl specifically checks for non-IEEE `long double`s on powerpc
+  # and will refuse to build if they are found to be present:
+  #
+  #   https://git.musl-libc.org/cgit/musl/tree/configure#n732
+  #
+  # This has saved musl as great deal of trouble that glibc is
+  # currently struggling with.  By using the same approach for both
+  # musl and glibc we avoid a lot of headaches that come up when
+  # "cross-compiling" from *-linux-gnu to *-linux-musl due to the
+  # libgcc bundled into *-linux-gnu's being linked with the emitted
+  # binaries.
+  #
+  # More details:
+  #
+  #   https://gcc.gnu.org/wiki/Ieee128PowerPC
+  #   https://gcc.gnu.org/onlinedocs/gcc/Floating-Types.html
+  #   https://fedoraproject.org/wiki/Changes/PPC64LE_Float128_Transition
+  #   https://en.m.wikipedia.org/wiki/Long_double
+  #   https://gcc.gnu.org/install/configure.html
+  #
+  # Below are the three possible valid combinations of options, with
+  # two commented out:
+  #
+  (lib.optionals targetPlatform.isPower64 [ "--without-long-double-128" "--with-long-double-64" ])
 ]
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 9884c219ff60..62652b3183b9 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -87,6 +87,11 @@ rec {
         ];
         cmakeFlags = (args.cmakeFlags or []) ++ [ "-DBUILD_SHARED_LIBS:BOOL=OFF" ];
         mesonFlags = (args.mesonFlags or []) ++ [ "-Ddefault_library=static" ];
+      } // lib.optionalAttrs stdenv.hostPlatform.isPower64 {
+        # this is an artifact of the bootstrap-files being built prior
+        # to moving to IEEE doubles on powerpc64le; it would go away
+        # if we regenerated the bootstrap-files
+        hardeningDisable = (args.hardeningDisable or []) ++ [ "stackprotector" ];
       });
     });
 
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 2d47e35b4ba2..bd87d264269f 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -303,14 +303,20 @@ in
       gcc-unwrapped =
         let makeStaticLibrariesAndMark = pkg:
               lib.makeOverridable (pkg.override { stdenv = self.makeStaticLibraries self.stdenv; })
-                .overrideAttrs (a: { pname = "${a.pname}-stage3"; });
+                .overrideAttrs (a: {
+                  # this is an artifact of the bootstrap-files being built prior
+                  # to moving to IEEE doubles on powerpc64le; it would go away
+                  # if we regenerated the bootstrap-files
+                  NIX_CFLAGS_COMPILE = (a.NIX_CFLAGS_COMPILE or "") + " -mlong-double-64";
+                  pname = "${a.pname}-stage3";
+                });
         in super.gcc-unwrapped.override {
         # Link GCC statically against GMP etc.  This makes sense because
         # these builds of the libraries are only used by GCC, so it
         # reduces the size of the stdenv closure.
         gmp = makeStaticLibrariesAndMark super.gmp;
         mpfr = makeStaticLibrariesAndMark super.mpfr;
-        libmpc = makeStaticLibrariesAndMark super.libmpc;
+        libmpc = lib.makeOverridable (makeStaticLibrariesAndMark super.libmpc).overrideAttrs (_: { doCheck = false; });
         isl = makeStaticLibrariesAndMark super.isl_0_20;
         # Use a deterministically built compiler
         # see https://github.com/NixOS/nixpkgs/issues/108475 for context
