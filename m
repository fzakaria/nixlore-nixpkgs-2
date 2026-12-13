From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsCross.x86_64-netbsd.buildPackages.gcc: fix build
Date: Sun, 13 Dec 2026 12:57:47 +0000
Message-ID: <601843.patch.09d2542a5c18@nixpkgs.nixlore.dev>
In-Reply-To: <601843@nixpkgs.nixlore.dev>
References: <601843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601843/commits/09d2542a5c1815661da7234b17f7e3778e181311
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building monolithic `gcc` as a cross-compiler for NetBSD currently fails
`libatomic`'s configure check "whether the C compiler works" with:

  ld.bfd: /build/build/./gcc/crtbegin.o: relocation R_X86_64_32 against
  hidden symbol `__TMC_END__' can not be used when making a PIE object
  ld.bfd: failed to set dynamic section sizes: bad value

Bisection shows that this regression was introduced with
ccc56d1a79ff2a0f528cecf5e36eb76beaacc8c0, which enabled PIE by default.
Note: The build failure for `pkgsCross.x86_64-netbsd.buildPackages.gcc`
is only visible at this commit when applying both
000869995e5e80069aa5e8ebb3400d92b4ee902f and
3eb8f134a0e6beac80b4bba80e793b3957011593 to fix the build of
dependencies.

This does not come up with regular `pkgsCross.x86_64-netbsd.stdenv`,
because d67ee71d40f72d126ca97250f1f853bbefd8edab switched that to use
gcc-ng. However, monolithic gcc is still required to build
`pkgsCross.x86_64-netbsd.clangStdenv`.

Even though gcc-ng also enables PIE by default, the build succeeds here.
My understanding is, that this is because of at least one of:
1. `libgcc` is built separately from `gcc`, and only the latter enables
the PIE by default flag. This in turn leads `libgcc`'s makefile to
define `CRTSTUFF_FLAGS` without `-no-pie`.
2. The separately built libraries, such as `libatomic`, depend on
`libc`'s `crtbegin.o`, not the one created by GCC during the monolithic
build.

Inspecting both versions of `crtbegin.o` with `objdump -r` tells me that
the monolithic GCC variant uses the above mentioned `R_X86_64_32`
relocation type, while both `libc`'s and gcc-ng's use `R_X86_64_PC32`.
As mentioned earlier this comes from adding `NO_PIE_CFLAGS` in
`CRTSTUFF_FLAGS` in `libgcc`'s makefile. This was introcued in GCC with
https://gcc.gnu.org/cgit/gcc/commit/?id=428b381275bc95032274440f02d7719225de2c17,
but the commit message does not give a reason for it. However, the
initial patch send to GCC's mailing list at
https://gcc.gnu.org/legacy-ml/gcc-patches/2013-11/msg01515.html mentions
the following:

  We can't compile the compiler or the crt stuff with -fPIE it will
  brake the PCH and the crtbegin and crtend files.

Apparently this lead to build failures for NetBSD eventually, which were
reported in https://gcc.gnu.org/bugzilla/show_bug.cgi?id=87221. NetBSD
then temporarily carried a patch to add `-fPIC` to `CRTSTUFF_FLAGS`,
before this was "fixed" in GCC with
https://gcc.gnu.org/cgit/gcc/commit/?id=a0f503a0f4335a7ff8958d2e15df03d62c1dcd92.
Unfortunately, that fix does not seem to work for us.

There are probably other angles to tackle this from, one could:
- try to use `libc`'s crtbegin/crtend use over GCC's when building
monolithic GCC.
- see whether `clangStdenv` could be built with gcc-ng for NetBSD
(personally not interested in that, because I'm looking at NetBSD due to
its no-AI-policy, and gcc-ng has a lot of LLM-written code...).
- investigate why the NetBSD specific startfile spec (using
`crtbeginS.o` for PIE) does not take effect in our case.

Note: The patch doesn't apply cleanly for versions <16, although it is
very likely to work just fine as well. I didn't bother to try fixing
older versions, yet - this could be done once actually needed.
---
 .../gcc/patches/16/crtstuff-flags-pie.patch   | 23 +++++++++++++++++++
 .../compilers/gcc/patches/default.nix         |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc/patches/16/crtstuff-flags-pie.patch

diff --git a/pkgs/development/compilers/gcc/patches/16/crtstuff-flags-pie.patch b/pkgs/development/compilers/gcc/patches/16/crtstuff-flags-pie.patch
new file mode 100644
index 000000000000..99066ad02db2
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/16/crtstuff-flags-pie.patch
@@ -0,0 +1,23 @@
+There is no fundamental reason to compile crt stuff with -no-pie.
+On at least NetBSD this can cause build failures for monolithic GCC
+during configure along the lines of:
+
+  ld.bfd: /build/build/./gcc/crtbegin.o: relocation R_X86_64_32 against hidden
+  symbol `__TMC_END__' can not be used when making a PIE object
+  ld.bfd: failed to set dynamic section sizes: bad value
+
+--- a/libgcc/Makefile.in
++++ b/libgcc/Makefile.in
+@@ -298,11 +298,9 @@ override CFLAGS := $(filter-out -fprofile-generate -fprofile-use,$(CFLAGS))
+ INTERNAL_CFLAGS = $(CFLAGS) $(LIBGCC2_CFLAGS) $(HOST_LIBGCC2_CFLAGS) \
+ 		  $(INCLUDES) @set_have_cc_tls@ @set_use_emutls@
+ 
+-NO_PIE_CFLAGS = @NO_PIE_CFLAGS@
+-
+ # Options to use when compiling crtbegin/end.
+ CRTSTUFF_CFLAGS = -O2 $(GCC_CFLAGS) $(INCLUDES) $(MULTILIB_CFLAGS) -g0 \
+-  $(NO_PIE_CFLAGS) -finhibit-size-directive -fno-inline -fno-exceptions \
++  -finhibit-size-directive -fno-inline -fno-exceptions \
+   -fno-zero-initialized-in-bss -fno-toplevel-reorder -fno-tree-vectorize \
+   -fbuilding-libgcc -fno-stack-protector $(FORCE_EXPLICIT_EH_REGISTRY) \
+   $(INHIBIT_LIBC_CFLAGS) $(USE_TM_CLONE_REGISTRY)
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 6b7284111006..a84b84516595 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -111,6 +111,8 @@ optionals noSysDirs (
 # Allow room for the sign in libgomp device UIDs; GCC 16 otherwise fails with
 # -Werror=format-truncation when cross-compiling against glibc.
 ++ optional is16 ../ng/16/libgomp/uid-buffer-size.patch
+# Fix build with --enable-default-pie on at least NetBSD, seems to do no harm on other platforms.
+++ optional is16 ./16/crtstuff-flags-pie.patch
 
 ## 2. Patches relevant on specific platforms ####################################
 
