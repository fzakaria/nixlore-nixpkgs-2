From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Tue, 26 Apr 2022 10:14:00 +0000
Message-ID: <170402.patch.c1d38d6a71dd@nixpkgs.nixlore.dev>
In-Reply-To: <170402@nixpkgs.nixlore.dev>
References: <170402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170402/commits/c1d38d6a71dde519b89eaf25964d267cbcd6983f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit causes powerpc*-*-gnu to be configured with 64-bit `long
double` (the same as ordinary `double`) rather than the nonstandard,
non-IEEE "IBM double" format from AIX.  Support for using only IEEE
128-bit doubles in glibc is not yet ready.

This resolves a large number of package test failures caused by weird
nonstandard floating-point semantics.

There is a long comment included in gcc/common/platform-flags.nix
explaining the situation and the reasoning.
---
 .../compilers/gcc/common/platform-flags.nix   | 52 +++++++++++++++++--
 1 file changed, 49 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/platform-flags.nix b/pkgs/development/compilers/gcc/common/platform-flags.nix
index bd5a72f96036..3d77285439aa 100644
--- a/pkgs/development/compilers/gcc/common/platform-flags.nix
+++ b/pkgs/development/compilers/gcc/common/platform-flags.nix
@@ -10,7 +10,53 @@ in lib.concatLists [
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
+  (lib.optionals targetPlatform.isPower64 [ "--with-long-double-64" ])
+  #
+  # glibc gets very unhappy with these flags:
+  #(lib.optionals targetPlatform.isPower64 [ "--with-long-double-128"   "--with-long-double-format=ieee" ])
+  #
+  # this is the default; should be equivalent to not adding any flags at all:
+  #(lib.optionals targetPlatform.isPower64 [ "--with-long-double-128"   "--with-long-double-format=ibm" ])
 ]
