From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] stdenv: support serenity
Date: Sat, 13 Aug 2022 19:36:43 +0000
Message-ID: <186484.patch.a69c4eae3ec1@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/a69c4eae3ec1b91edd7b24326dc586ae3894b4a7
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bintools-wrapper/default.nix              |   1 +
 pkgs/development/compilers/gcc/12/default.nix |   3 +
 .../compilers/gcc/12/support-serenity.patch   | 479 ++++++++++++++++++
 .../compilers/gcc/common/configure-flags.nix  |   8 +
 .../tools/misc/binutils/default.nix           |   3 +
 .../misc/binutils/support-serenity.patch      | 159 ++++++
 pkgs/os-specific/serenity/common.nix          |  29 ++
 pkgs/os-specific/serenity/libc.nix            | 105 ++++
 pkgs/stdenv/cross/default.nix                 |   2 +-
 pkgs/stdenv/generic/default.nix               |   2 +-
 pkgs/top-level/all-packages.nix               |   8 +-
 11 files changed, 796 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/compilers/gcc/12/support-serenity.patch
 create mode 100644 pkgs/development/tools/misc/binutils/support-serenity.patch
 create mode 100644 pkgs/os-specific/serenity/common.nix
 create mode 100644 pkgs/os-specific/serenity/libc.nix

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index adaf80dcd916..4780d955c610 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -91,6 +91,7 @@ let
     else if targetPlatform.isLoongArch64              then "${sharedLibraryLoader}/lib/ld-linux-loongarch*.so.1"
     else if targetPlatform.isDarwin                   then "/usr/lib/dyld"
     else if targetPlatform.isFreeBSD                  then "/libexec/ld-elf.so.1"
+    else if targetPlatform.isSerenity                 then "${sharedLibraryLoader}/lib/Loader.so"
     else if lib.hasSuffix "pc-gnu" targetPlatform.config then "ld.so.1"
     else "";
 
diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
index b816c554fa39..09be2d24c638 100644
--- a/pkgs/development/compilers/gcc/12/default.nix
+++ b/pkgs/development/compilers/gcc/12/default.nix
@@ -81,6 +81,9 @@ let majorVersion = "12";
           sha256 = "sha256-naL5ZNiurqfDBiPSU8PTbTmLqj25B+vjjiqc4fAFgYs=";
         })
       ] ++ optional langD ../libphobos.patch
+      # Adds support for Serenity
+      # https://github.com/SerenityOS/serenity/tree/3fa9c9bda48d86ae5fa3759aa91a2e0b6ba47d22/Toolchain/Patches/gcc
+      ++ optional targetPlatform.isSerenity ./support-serenity.patch
 
       # backport fixes to build gccgo with musl libc
       ++ optionals (langGo && stdenv.hostPlatform.isMusl) [
diff --git a/pkgs/development/compilers/gcc/12/support-serenity.patch b/pkgs/development/compilers/gcc/12/support-serenity.patch
new file mode 100644
index 000000000000..7260dce81478
--- /dev/null
+++ b/pkgs/development/compilers/gcc/12/support-serenity.patch
@@ -0,0 +1,479 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Andreas Kling <awesomekling@gmail.com>
+Date: Fri, 5 Apr 2019 03:02:52 +0200
+Subject: [PATCH] Add a gcc driver for SerenityOS
+
+This patch adds support for the `*-*-serenity` target to gcc.
+
+It specifies which flags need to be passed to the linker, defines the
+__serenity__ macro, sets the correct underlying type of `size_t` and
+`ptrdiff_t`, and enables IFUNCs.
+
+Co-Authored-By: Gunnar Beutner <gbeutner@serenityos.org>
+Co-Authored-By: Itamar <itamar8910@gmail.com>
+Co-Authored-By: Daniel Bertalan <dani@danielbertalan.dev>
+Co-Authored-By: Nico Weber <thakis@chromium.org>
+Co-Authored-By: Tim Schumacher <timschumi@gmx.de>
+Co-Authored-By: Andrew Kaster <andrewdkaster@gmail.com>
+Co-Authored-By: Brian Gianforcaro <bgianf@serenityos.org>
+Co-Authored-By: Philip Herron <herron.philip@googlemail.com>
+Co-Authored-By: Shannon Booth <shannon.ml.booth@gmail.com>
+---
+ gcc/config.gcc             | 20 +++++++++++++++
+ gcc/config/i386/serenity.h |  7 ++++++
+ gcc/config/serenity.h      | 51 ++++++++++++++++++++++++++++++++++++++
+ gcc/config/serenity.opt    | 35 ++++++++++++++++++++++++++
+ 4 files changed, 113 insertions(+)
+ create mode 100644 gcc/config/i386/serenity.h
+ create mode 100644 gcc/config/serenity.h
+ create mode 100644 gcc/config/serenity.opt
+
+diff --git a/gcc/config.gcc b/gcc/config.gcc
+index c5064dd376660c192d5573997b4fc86b6b3e3838..f8a468c6f86c559eda37f780cf592245e42c78ac 100644
+--- a/gcc/config.gcc
++++ b/gcc/config.gcc
+@@ -673,6 +673,13 @@ x86_cpus="generic intel"
+ 
+ # Common parts for widely ported systems.
+ case ${target} in
++*-*-serenity*)
++  gas=yes
++  gnu_ld=yes
++  default_use_cxa_atexit=yes
++  extra_options="${extra_options} serenity.opt"
++  tmake_file="t-slibgcc"
++  ;;
+ *-*-darwin*)
+   tmake_file="t-darwin "
+   tm_file="${tm_file} darwin.h"
+@@ -1087,6 +1094,19 @@ case ${target} in
+ esac
+ 
+ case ${target} in
++i[34567]86-*-serenity*)
++    default_gnu_indirect_function=yes
++    tm_file="${tm_file} i386/unix.h i386/att.h dbxelf.h elfos.h glibc-stdint.h i386/i386elf.h serenity.h i386/serenity.h"
++    ;;
++x86_64-*-serenity*)
++    default_gnu_indirect_function=yes
++    tm_file="${tm_file} i386/unix.h i386/att.h dbxelf.h elfos.h glibc-stdint.h i386/i386elf.h i386/x86-64.h serenity.h i386/serenity.h"
++    ;;
++aarch64-*-serenity*)
++    default_gnu_indirect_function=yes
++    tm_file="${tm_file} dbxelf.h elfos.h aarch64/aarch64-elf.h glibc-stdint.h serenity.h"
++    tmake_file="${tmake_file} aarch64/t-aarch64"
++    ;;
+ aarch64*-*-elf | aarch64*-*-fuchsia* | aarch64*-*-rtems*)
+ 	tm_file="${tm_file} dbxelf.h elfos.h newlib-stdint.h"
+ 	tm_file="${tm_file} aarch64/aarch64-elf.h aarch64/aarch64-errata.h aarch64/aarch64-elf-raw.h"
+diff --git a/gcc/config/i386/serenity.h b/gcc/config/i386/serenity.h
+new file mode 100644
+index 0000000000000000000000000000000000000000..53a4b8e93b74b4808a4bfed91c4d5558217c584a
+--- /dev/null
++++ b/gcc/config/i386/serenity.h
+@@ -0,0 +1,7 @@
++/* Ensure that we are using the SIZE_TYPE indicated by SysV */
++#undef SIZE_TYPE
++#define SIZE_TYPE    (TARGET_64BIT ? "long unsigned int" : "unsigned int")
++
++/* Ensure that ptrdiff_t matches the actual pointer size */
++#undef PTRDIFF_TYPE
++#define PTRDIFF_TYPE    (TARGET_64BIT ? "long int" : "int")
+diff --git a/gcc/config/serenity.h b/gcc/config/serenity.h
+new file mode 100644
+index 0000000000000000000000000000000000000000..17551aaa1a07e6c0b7365f98899375122ba12529
+--- /dev/null
++++ b/gcc/config/serenity.h
+@@ -0,0 +1,51 @@
++/* Useful if you wish to make target-specific GCC changes. */
++#undef TARGET_SERENITY
++#define TARGET_SERENITY 1
++
++#if defined(HAVE_LD_EH_FRAME_HDR)
++#define LINK_EH_SPEC "%{!static|static-pie:--eh-frame-hdr} "
++#endif
++
++/* Default arguments you want when running your
++   x86_64-serenity-gcc toolchain */
++#undef LIB_SPEC
++#define LIB_SPEC "-lc" /* link against C standard library */
++
++/* Files that are linked before user code.
++   The %s tells GCC to look for these files in the library directory. */
++#undef STARTFILE_SPEC
++#define STARTFILE_SPEC "%{!shared:crt0.o%s} crti.o%s %{shared: %{!fbuilding-libgcc:crt0_shared.o%s}} %{shared|static-pie|!no-pie:crtbeginS.o%s; :crtbegin.o%s}"
++
++/* Files that are linked after user code. */
++#undef ENDFILE_SPEC
++#define ENDFILE_SPEC "%{shared|static-pie|!no-pie:crtendS.o%s; :crtend.o%s} crtn.o%s"
++
++#undef LINK_SPEC
++#define LINK_SPEC "%{shared:-shared} %{static:-static} %{!static: %{rdynamic:-export-dynamic} -dynamic-linker /usr/lib/Loader.so}"
++
++#undef CC1_SPEC
++#define CC1_SPEC "-ftls-model=initial-exec %{!fno-pic:%{!fno-PIC:%{!fpic:%{!fPIC: -fPIC}}}} -fno-semantic-interposition"
++
++#undef CC1PLUS_SPEC
++#define CC1PLUS_SPEC "-ftls-model=initial-exec"
++
++#undef CPP_SPEC
++#define CPP_SPEC "%{posix:-D_POSIX_SOURCE} %{pthread:-D_REENTRANT}"
++
++/* Use --as-needed -lgcc_s for eh support. */
++#define USE_LD_AS_NEEDED 1
++
++/* We don't have a separate math library, it's included within libc. While we do have compatibility
++   linker scripts in place, just don't add it to the linker invocation to begin with. */
++#define MATH_LIBRARY ""
++
++/* Additional predefined macros. */
++#undef TARGET_OS_CPP_BUILTINS
++#define TARGET_OS_CPP_BUILTINS()      \
++  do {                                \
++    builtin_define ("__serenity__");      \
++    builtin_define ("__unix__");      \
++    builtin_assert ("system=serenity");   \
++    builtin_assert ("system=unix");   \
++    builtin_assert ("system=posix");   \
++  } while(0);
+diff --git a/gcc/config/serenity.opt b/gcc/config/serenity.opt
+new file mode 100644
+index 0000000000000000000000000000000000000000..2756a5575480449a2c46b9fdfde541ba2787a263
+--- /dev/null
++++ b/gcc/config/serenity.opt
+@@ -0,0 +1,35 @@
++; SerenityOS options.
++
++; Copyright (C) 2021 Gunnar Beutner <gunnar@beutner.name>
++;
++; This file is part of GCC.
++;
++; GCC is free software; you can redistribute it and/or modify it under
++; the terms of the GNU General Public License as published by the Free
++; Software Foundation; either version 3, or (at your option) any later
++; version.
++;
++; GCC is distributed in the hope that it will be useful, but WITHOUT ANY
++; WARRANTY; without even the implied warranty of MERCHANTABILITY or
++; FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License
++; for more details.
++;
++; You should have received a copy of the GNU General Public License
++; along with GCC; see the file COPYING3.  If not see
++; <http://www.gnu.org/licenses/>.
++
++; See the GCC internals manual (options.texi) for a description of
++; this file's format.
++
++; Please try to keep this file in ASCII collating order.
++
++posix
++Driver
++
++pthread
++Driver
++
++rdynamic
++Driver
++
++; This comment is to ensure we retain the blank line above.
+-- 
+2.17.0
+
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Andreas Kling <awesomekling@gmail.com>
+Date: Fri, 5 Apr 2019 03:02:52 +0200
+Subject: [PATCH] fixincludes: Skip for SerenityOS targets
+
+`fixincludes` is responsible for fixing mistakes in system headers that
+rely in compiler extensions that GCC doesn't support or cause errors in
+C++ mode.
+
+Our headers don't have such problems, so this hack is of no use for us.
+---
+ fixincludes/mkfixinc.sh | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/fixincludes/mkfixinc.sh b/fixincludes/mkfixinc.sh
+index df90720b716f2386f343f5ba46a2d8d706188dd5..a45cdd0de6833a1e632292722387be453a079053 100755
+--- a/fixincludes/mkfixinc.sh
++++ b/fixincludes/mkfixinc.sh
+@@ -11,6 +11,7 @@ target=fixinc.sh
+ 
+ # Check for special fix rules for particular targets
+ case $machine in
++    *-serenity* | \
+     i?86-*-cygwin* | \
+     i?86-*-mingw32* | \
+     x86_64-*-mingw32* | \
+-- 
+2.17.0
+
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Andreas Kling <awesomekling@gmail.com>
+Date: Mon, 16 May 2022 15:01:06 +0200
+Subject: [PATCH] libgcc: Build for SerenityOS
+
+This patch enables building gcc's own C runtime files, and sets up
+exception handling support.
+
+Co-Authored-By: Gunnar Beutner <gbeutner@serenityos.org>
+Co-Authored-By: Itamar <itamar8910@gmail.com>
+Co-Authored-By: Nico Weber <thakis@chromium.org>
+Co-Authored-By: Andrew Kaster <andrewdkaster@gmail.com>
+Co-Authored-By: Daniel Bertalan <dani@danielbertalan.dev>
+Co-Authored-By: Philip Herron <herron.philip@googlemail.com>
+Co-Authored-By: Shannon Booth <shannon.ml.booth@gmail.com>
+---
+ gcc/configure               |  3 +++
+ libgcc/config.host          | 16 ++++++++++++++++
+ libgcc/unwind-dw2-fde-dip.c |  6 ++++++
+ 3 files changed, 25 insertions(+)
+
+diff --git a/gcc/configure b/gcc/configure
+index 5ce0557719a9fe0acf9a0f0ffaf949e9eeba0eb1..2deaac5bc85815a7e3efc47a935fb81fca9b24da 100755
+--- a/gcc/configure
++++ b/gcc/configure
+@@ -31608,6 +31608,9 @@ case "$target" in
+   *-linux-musl*)
+     gcc_cv_target_dl_iterate_phdr=yes
+     ;;
++  *-serenity*)
++    gcc_cv_target_dl_iterate_phdr=yes
++    ;;
+ esac
+ 
+ if test x$gcc_cv_target_dl_iterate_phdr = xyes; then
+diff --git a/libgcc/config.host b/libgcc/config.host
+index 8c56fcae5d2fdfcc8d1f9b2614f0c41ad44f258f..f5855cfa66d7950c3d7565ad938b4e4727d7b46d 100644
+--- a/libgcc/config.host
++++ b/libgcc/config.host
+@@ -1534,6 +1534,22 @@ nvptx-*)
+ 	tmake_file="$tmake_file nvptx/t-nvptx"
+ 	extra_parts="crt0.o"
+ 	;;
++i[34567]86-*-serenity*)
++	extra_parts="$extra_parts crti.o crtbegin.o crtbeginS.o crtend.o crtendS.o crtn.o"
++	tmake_file="$tmake_file i386/t-crtstuff t-crtstuff-pic t-libgcc-pic t-slibgcc t-eh-dw2-dip"
++	;;
++x86_64-*-serenity*)
++	extra_parts="$extra_parts crti.o crtbegin.o crtbeginS.o crtend.o crtendS.o crtn.o"
++	tmake_file="$tmake_file i386/t-crtstuff t-crtstuff-pic t-libgcc-pic t-slibgcc t-eh-dw2-dip"
++	;;
++aarch64-*-serenity*)
++	extra_parts="$extra_parts crti.o crtbegin.o crtbeginS.o crtend.o crtendS.o crtn.o"
++	extra_parts="$extra_parts crtfastmath.o"
++	tmake_file="$tmake_file ${cpu_type}/t-aarch64"
++	tmake_file="$tmake_file ${cpu_type}/t-lse t-slibgcc t-slibgcc-libgcc t-slibgcc-gld-nover"
++	tmake_file="$tmake_file ${cpu_type}/t-softfp t-softfp t-crtfm"
++	md_unwind_header=aarch64/aarch64-unwind.h
++	;;
+ *)
+ 	echo "*** Configuration ${host} not supported" 1>&2
+ 	exit 1
+diff --git a/libgcc/unwind-dw2-fde-dip.c b/libgcc/unwind-dw2-fde-dip.c
+index 7f9be5e6b021a539278570ad202f1f9c45311ca1..817c3fe219252ab3e1707913ebd53dfd97616b58 100644
+--- a/libgcc/unwind-dw2-fde-dip.c
++++ b/libgcc/unwind-dw2-fde-dip.c
+@@ -57,6 +57,12 @@
+ # define USE_PT_GNU_EH_FRAME
+ #endif
+ 
++#if !defined(inhibit_libc) && defined(HAVE_LD_EH_FRAME_HDR) \
++    && defined(TARGET_DL_ITERATE_PHDR) \
++    && defined(__serenity__)
++# define USE_PT_GNU_EH_FRAME
++#endif
++
+ #if !defined(inhibit_libc) && defined(HAVE_LD_EH_FRAME_HDR) \
+     && defined(TARGET_DL_ITERATE_PHDR) \
+     && defined(__linux__)
+-- 
+2.17.0
+
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Andreas Kling <awesomekling@gmail.com>
+Date: Mon, 16 May 2022 15:03:14 +0200
+Subject: [PATCH] libgcc: Do not link libgcc_s to LibC
+
+The toolchain is built before LibC, so linking to the C runtime library
+would fail.
+
+Co-Authored-By: Gunnar Beutner <gbeutner@serenityos.org>
+Co-Authored-By: Daniel Bertalan <dani@danielbertalan.dev>
+Co-Authored-By: Itamar <itamar8910@gmail.com>
+Co-Authored-By: Nico Weber <thakis@chromium.org>
+Co-Authored-By: Philip Herron <herron.philip@googlemail.com>
+Co-Authored-By: Shannon Booth <shannon.ml.booth@gmail.com>
+---
+ libgcc/config/t-slibgcc | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/libgcc/config/t-slibgcc b/libgcc/config/t-slibgcc
+index 4efd7b43dff96b6adb87993e4c66cbcb5ae144dc..932fa0cfbdeff6bb029fcf4b44d93d126d1ecd5f 100644
+--- a/libgcc/config/t-slibgcc
++++ b/libgcc/config/t-slibgcc
+@@ -26,7 +26,6 @@ SHLIB_MAP = @shlib_map_file@
+ SHLIB_OBJS = @shlib_objs@
+ SHLIB_DIR = @multilib_dir@
+ SHLIB_SLIBDIR_QUAL = @shlib_slibdir_qual@
+-SHLIB_LC = -lc
+ SHLIB_MAKE_SOLINK = $(LN_S) $(SHLIB_SONAME) $(SHLIB_DIR)/$(SHLIB_SOLINK)
+ SHLIB_INSTALL_SOLINK = $(LN_S) $(SHLIB_SONAME) \
+ 	$(DESTDIR)$(slibdir)$(SHLIB_SLIBDIR_QUAL)/$(SHLIB_SOLINK)
+-- 
+2.17.0
+
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Daniel Bertalan <dani@danielbertalan.dev>
+Date: Mon, 16 May 2022 15:04:33 +0200
+Subject: [PATCH] i386: Disable math errno for SerenityOS
+
+SerenityOS uses exceptions for math error handling, which allows the
+compiler to do more optimizations on calls to math functions. This patch
+has the effect of setting -fno-math-errno by default.
+---
+ gcc/common/config/i386/i386-common.cc | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/gcc/common/config/i386/i386-common.cc b/gcc/common/config/i386/i386-common.cc
+index 07fdd045f3032a445a0be45fa62eab9636c3ce2f..6e241956311fbcee3d7e04c7a30f4b73cd61877f 100644
+--- a/gcc/common/config/i386/i386-common.cc
++++ b/gcc/common/config/i386/i386-common.cc
+@@ -1707,6 +1707,10 @@ ix86_option_init_struct (struct gcc_options *opts)
+        avoid calling them when that's the only reason we would.  */
+     opts->x_flag_errno_math = 0;
+ 
++#ifdef TARGET_SERENITY
++  opts->x_flag_errno_math = 0;
++#endif
++
+   opts->x_flag_pcc_struct_return = 2;
+   opts->x_flag_asynchronous_unwind_tables = 2;
+ }
+-- 
+2.17.0
+
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Andreas Kling <awesomekling@gmail.com>
+Date: Mon, 16 May 2022 15:08:53 +0200
+Subject: [PATCH] libstdc++: Support SerenityOS
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+During the toolchain build, SerenityOS libraries are not available, so
+we have to manually tell libstdc++ about what our LibC supports.
+
+In most places, we take the Newlib code paths.
+
+Co-Authored-By: Gunnar Beutner <gbeutner@serenityos.org>
+Co-Authored-By: Daniel Bertalan <dani@danielbertalan.dev>
+Co-Authored-By: Itamar <itamar8910@gmail.com>
+Co-Authored-By: James Mintram <me@jamesrm.com>
+Co-Authored-By: Martin Bříza <m@rtinbriza.cz>
+Co-Authored-By: Nico Weber <thakis@chromium.org>
+Co-Authored-By: Philip Herron <herron.philip@googlemail.com>
+Co-Authored-By: Shannon Booth <shannon.ml.booth@gmail.com>
+---
+ libstdc++-v3/acinclude.m4   |  4 ++--
+ libstdc++-v3/configure      | 11 ++++++++---
+ libstdc++-v3/configure.host |  3 +++
+ libstdc++-v3/crossconfig.m4 |  2 +-
+ 4 files changed, 14 insertions(+), 6 deletions(-)
+
+diff --git a/libstdc++-v3/acinclude.m4 b/libstdc++-v3/acinclude.m4
+index e3cc3a8e867d3428d34f2b4db9c47104a0385450..6e30c391dac74101321a52ca17d8215c05f87844 100644
+--- a/libstdc++-v3/acinclude.m4
++++ b/libstdc++-v3/acinclude.m4
+@@ -1374,7 +1374,7 @@ AC_DEFUN([GLIBCXX_ENABLE_LIBSTDCXX_TIME], [
+         ac_has_nanosleep=yes
+         ac_has_sched_yield=yes
+         ;;
+-      freebsd*|netbsd*|dragonfly*|rtems*)
++      freebsd*|netbsd*|dragonfly*|rtems*|serenity*)
+         ac_has_clock_monotonic=yes
+         ac_has_clock_realtime=yes
+         ac_has_nanosleep=yes
+@@ -2421,7 +2421,7 @@ AC_DEFUN([GLIBCXX_ENABLE_CLOCALE], [
+       dragonfly* | freebsd*)
+ 	enable_clocale_flag=dragonfly
+ 	;;
+-      openbsd*)
++      openbsd* | serenity*)
+ 	enable_clocale_flag=newlib
+ 	;;
+       *)
+diff --git a/libstdc++-v3/configure b/libstdc++-v3/configure
+index eac6039212168e1cd33e1b6c2b938324fd403f12..11d23dba48e5799c31335f71911e1c4dca65a245 100755
+--- a/libstdc++-v3/configure
++++ b/libstdc++-v3/configure
+@@ -11914,6 +11914,11 @@ else
+     lt_cv_dlopen_libs=
+     ;;
+ 
++  serenity*)
++    lt_cv_dlopen="dlopen"
++    lt_cv_dlopen_libs=""
++    ;;
++
+   darwin*)
+   # if libdl is installed we need to link against it
+     { $as_echo "$as_me:${as_lineno-$LINENO}: checking for dlopen in -ldl" >&5
+@@ -16478,7 +16483,7 @@ fi
+       dragonfly* | freebsd*)
+ 	enable_clocale_flag=dragonfly
+ 	;;
+-      openbsd*)
++      openbsd* | serenity*)
+ 	enable_clocale_flag=newlib
+ 	;;
+       *)
+@@ -20569,7 +20574,7 @@ fi
+         ac_has_nanosleep=yes
+         ac_has_sched_yield=yes
+         ;;
+-      freebsd*|netbsd*|dragonfly*|rtems*)
++      freebsd*|netbsd*|dragonfly*|rtems*|serenity*)
+         ac_has_clock_monotonic=yes
+         ac_has_clock_realtime=yes
+         ac_has_nanosleep=yes
+@@ -29245,7 +29250,7 @@ case "${host}" in
+     # This is a freestanding configuration; there is nothing to do here.
+     ;;
+ 
+-  avr*-*-*)
++  avr*-*-* | *serenity*)
+     $as_echo "#define HAVE_ACOSF 1" >>confdefs.h
+ 
+     $as_echo "#define HAVE_ASINF 1" >>confdefs.h
+diff --git a/libstdc++-v3/configure.host b/libstdc++-v3/configure.host
+index ec32980aa0db898623804980af65dad588e4d9f5..e060300f3777fbd38795954ca75e9c4809cfc4e3 100644
+--- a/libstdc++-v3/configure.host
++++ b/libstdc++-v3/configure.host
+@@ -297,6 +297,9 @@ case "${host_os}" in
+     # Use libatomic if necessary and avoid libstdc++ specific atomicity support
+     atomicity_dir="cpu/generic/atomicity_builtins"
+     ;;
++  serenity*)
++    os_include_dir="os/newlib"
++    ;;
+   solaris2*)
+     os_include_dir="os/solaris"
+     ;;
+diff --git a/libstdc++-v3/crossconfig.m4 b/libstdc++-v3/crossconfig.m4
+index ae5283b7ad378934b409455e7409ac9cac26a20a..b9fc96e942cba64aa76de1decc0daa9999fd53e9 100644
+--- a/libstdc++-v3/crossconfig.m4
++++ b/libstdc++-v3/crossconfig.m4
+@@ -9,7 +9,7 @@ case "${host}" in
+     # This is a freestanding configuration; there is nothing to do here.
+     ;;
+ 
+-  avr*-*-*)
++  avr*-*-* | *serenity*)
+     AC_DEFINE(HAVE_ACOSF)
+     AC_DEFINE(HAVE_ASINF)
+     AC_DEFINE(HAVE_ATAN2F)
+-- 
+2.17.0
+
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index aa8ecc62e55a..cc8b1317bf59 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -229,6 +229,14 @@ let
       # On Illumos/Solaris GNU as is preferred
       "--with-gnu-as" "--without-gnu-ld"
     ]
+    ++ lib.optionals (targetPlatform.libc == "serenity") [
+      "--enable-initfini-array"
+      "--enable-threads=posix"
+      "--with-linker-hash-style=gnu"
+      "--disable-nls"
+      # provided by libc
+      "--disable-libssp"
+    ]
     ++ lib.optional (targetPlatform.libc == "musl")
       # musl at least, disable: https://git.buildroot.net/buildroot/commit/?id=873d4019f7fb00f6a80592224236b3ba7d657865
       "--disable-libmpx"
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 0a2610ffd2e7..80312163e221 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -98,6 +98,9 @@ stdenv.mkDerivation (finalAttrs: {
   # Patch from arch-community
   # https://github.com/archlinux/svntogit-community/blob/c8d53dd1734df7ab15931f7fad0c9acb8386904c/trunk/avr-size.patch
   ++ lib.optional targetPlatform.isAvr ./avr-size.patch
+  # Adds support for SerenityOS target
+  # https://github.com/SerenityOS/serenity/blob/cff303bd6983cd05848b6f43fb93ec9f346ae9ab/Toolchain/Patches/binutils/0001-Add-support-for-SerenityOS.patch
+  ++ lib.optional targetPlatform.isSerenity ./support-serenity.patch
   ++ lib.optional stdenv.targetPlatform.isWindows ./windres-locate-gcc.patch
   ++ lib.optional stdenv.targetPlatform.isMips64n64
      # this patch is from debian:
diff --git a/pkgs/development/tools/misc/binutils/support-serenity.patch b/pkgs/development/tools/misc/binutils/support-serenity.patch
new file mode 100644
index 000000000000..d02683d1aa8d
--- /dev/null
+++ b/pkgs/development/tools/misc/binutils/support-serenity.patch
@@ -0,0 +1,159 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Daniel Bertalan <dani@danielbertalan.dev>
+Date: Mon, 27 Mar 2023 19:24:04 +1100
+Subject: [PATCH] Add support for SerenityOS
+
+Teaches the assembler, BFD, and the linker about the SerenityOS target
+triple.
+---
+ bfd/config.bfd           | 15 +++++++++++++++
+ gas/config/tc-i386.c     |  3 ++-
+ gas/config/te-serenity.h |  3 +++
+ gas/configure.tgt        |  2 ++
+ ld/Makefile.am           |  1 +
+ ld/Makefile.in           |  1 +
+ ld/configure.tgt         |  9 +++++++++
+ 7 files changed, 33 insertions(+), 1 deletion(-)
+ create mode 100644 gas/config/te-serenity.h
+
+diff --git a/bfd/config.bfd b/bfd/config.bfd
+index cdd4a2b..b943f2e 100644
+--- a/bfd/config.bfd
++++ b/bfd/config.bfd
+@@ -285,6 +285,11 @@ case "${targ}" in
+     targ_selvecs="aarch64_elf64_be_vec aarch64_elf32_le_vec aarch64_elf32_be_vec arm_elf32_le_vec arm_elf32_be_vec"
+     want64=true
+     ;;
++  aarch64-*-serenity*)
++    targ_defvec=aarch64_elf64_le_vec
++    targ_selvecs=
++    want64=true
++    ;;
+   aarch64-*-linux* | aarch64-*-netbsd*)
+     targ_defvec=aarch64_elf64_le_vec
+     targ_selvecs="aarch64_elf64_be_vec aarch64_elf32_le_vec aarch64_elf32_be_vec arm_elf32_le_vec arm_elf32_be_vec aarch64_pei_le_vec aarch64_pe_le_vec"
+@@ -666,6 +671,11 @@ case "${targ}" in
+     targ_selvecs=
+     targ64_selvecs=x86_64_elf64_vec
+     ;;
++  i[3-7]86-*-serenity*)
++    targ_defvec=i386_elf32_vec
++    targ_selvecs=
++    targ64_selvecs=x86_64_elf64_vec
++    ;;
+ #ifdef BFD64
+   x86_64-*-cloudabi*)
+     targ_defvec=x86_64_elf64_cloudabi_vec
+@@ -736,6 +746,11 @@ case "${targ}" in
+     targ_selvecs="i386_elf32_vec iamcu_elf32_vec x86_64_elf32_vec"
+     want64=true
+     ;;
++  x86_64-*-serenity*)
++    targ_defvec=x86_64_elf64_vec
++    targ_selvecs=i386_elf32_vec
++    want64=true
++    ;;
+ #endif
+   i[3-7]86-*-lynxos*)
+     targ_defvec=i386_elf32_vec
+diff --git a/gas/config/tc-i386.c b/gas/config/tc-i386.c
+index c5f124d..3b969dc 100644
+--- a/gas/config/tc-i386.c
++++ b/gas/config/tc-i386.c
+@@ -492,7 +492,8 @@ const char extra_symbol_chars[] = "*%-([{}"
+      && !defined (TE_Haiku)				\
+      && !defined (TE_FreeBSD)				\
+      && !defined (TE_DragonFly)				\
+-     && !defined (TE_NetBSD))
++     && !defined (TE_NetBSD)				\
++     && !defined (TE_SerenityOS))
+ /* This array holds the chars that always start a comment.  If the
+    pre-processor is disabled, these aren't very useful.  The option
+    --divide will remove '/' from this list.  */
+diff --git a/gas/config/te-serenity.h b/gas/config/te-serenity.h
+new file mode 100644
+index 0000000000000000000000000000000000000000..f38faf598cba7f561ed9528ee37328228ee55bdc
+--- /dev/null
++++ b/gas/config/te-serenity.h
+@@ -0,0 +1,3 @@
++#include "te-generic.h"
++
++#define TE_SerenityOS 1
+diff --git a/gas/configure.tgt b/gas/configure.tgt
+index 98205c3..4961fde 100644
+--- a/gas/configure.tgt
++++ b/gas/configure.tgt
+@@ -134,6 +134,7 @@ case ${generic_target} in
+       aarch64*-linux-gnu_ilp32)		arch=aarch64:32 ;;
+     esac ;;
+   aarch64*-*-netbsd*)			fmt=elf em=nbsd;;
++  aarch64*-*-serenity*)			fmt=elf em=serenity ;;
+   aarch64*-*-openbsd*)			fmt=elf;;
+   aarch64*-*-pe*)			fmt=coff em=pepaarch64 ;;
+   alpha-*-*vms*)			fmt=evax ;;
+@@ -264,6 +265,7 @@ case ${generic_target} in
+   i386-*-*nt*)				fmt=coff em=pe ;;
+   i386-*-rdos*)				fmt=elf ;;
+   i386-*-darwin*)			fmt=macho ;;
++  i386-*-serenity)			fmt=elf em=serenity ;;
+ 
+   ia16-*-elf*)				fmt=elf ;;
+ 
+diff --git a/ld/Makefile.am b/ld/Makefile.am
+index 001483f..dad8105 100644
+--- a/ld/Makefile.am
++++ b/ld/Makefile.am
+@@ -457,6 +457,7 @@ ALL_64_EMULATION_SOURCES = \
+ 	eelf_x86_64_cloudabi.c \
+ 	eelf_x86_64_fbsd.c \
+ 	eelf_x86_64_haiku.c \
++	eelf_x86_64_serenity.c \
+ 	eelf_x86_64_sol2.c \
+ 	ehppa64linux.c \
+ 	ei386pep.c \
+diff --git a/ld/Makefile.in b/ld/Makefile.in
+index eaba463..b51922c 100644
+--- a/ld/Makefile.in
++++ b/ld/Makefile.in
+@@ -957,6 +957,7 @@ ALL_64_EMULATION_SOURCES = \
+ 	eelf_x86_64_cloudabi.c \
+ 	eelf_x86_64_fbsd.c \
+ 	eelf_x86_64_haiku.c \
++	eelf_x86_64_serenity.c \
+ 	eelf_x86_64_sol2.c \
+ 	ehppa64linux.c \
+ 	ei386pep.c \
+diff --git a/ld/configure.tgt b/ld/configure.tgt
+index 41e95f2..ca99409 100644
+--- a/ld/configure.tgt
++++ b/ld/configure.tgt
+@@ -97,6 +97,9 @@ aarch64-*-freebsd*)	targ_emul=aarch64fbsd
+ aarch64-*-fuchsia*)	targ_emul=aarch64elf
+ 			targ_extra_emuls="aarch64elfb armelf armelfb"
+ 			;;
++aarch64-*-serenity*)	targ_emul=aarch64elf
++			targ_extra_emuls=
++			;;
+ aarch64_be-*-linux-gnu_ilp32)
+ 			targ_emul=aarch64linux32b
+ 			targ_extra_libpath="aarch64linuxb aarch64linux aarch64linux32 armelfb_linux_eabi armelf_linux_eabi"
+@@ -374,6 +377,9 @@ i[3-7]86-*-linux-*)	targ_emul=elf_i386
+ i[3-7]86-*-redox*)	targ_emul=elf_i386
+ 			targ_extra_emuls=elf_x86_64
+ 			;;
++i[3-7]86-*-serenity*)	targ_emul=elf_i386
++			targ64_extra_emuls="elf_x86_64"
++			;;
+ i[3-7]86-*-sysv[45]*)	targ_emul=elf_i386
+ 			targ_extra_emuls=elf_iamcu
+ 			;;
+@@ -1012,6 +1018,9 @@ x86_64-*-linux-*)	targ_emul=elf_x86_64
+ x86_64-*-redox*)	targ_emul=elf_x86_64
+ 			targ_extra_emuls=elf_i386
+ 			;;
++x86_64-*-serenity*)	targ_emul=elf_x86_64
++			targ_extra_emuls="elf_i386"
++			;;
+ x86_64-*-solaris2*)	targ_emul=elf_x86_64_sol2
+ 			targ_extra_emuls="elf_x86_64 elf_i386_sol2 elf_i386_ldso elf_i386 elf_iamcu"
+ 			targ_extra_libpath=$targ_extra_emuls
diff --git a/pkgs/os-specific/serenity/common.nix b/pkgs/os-specific/serenity/common.nix
new file mode 100644
index 000000000000..e1b411db348b
--- /dev/null
+++ b/pkgs/os-specific/serenity/common.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenvNoCC
+, buildPackages
+}:
+
+rec {
+  rev = "4d87072201efc4ef9086588255fbb1bb993872ab";
+
+  version = "unstable-2023-04-03";
+
+  # Fetch Serenity source and patch shebangs
+  src = buildPackages.stdenvNoCC.mkDerivation {
+    pname = "serenity-src";
+    inherit version;
+
+    src = buildPackages.fetchFromGitHub {
+      owner = "SerenityOS";
+      repo = "serenity";
+      sha256 = "Yb3j/eiGfARLFh1LFySnAFN/Z0xis6erphsLZLyUw9o=";
+      inherit rev;
+    };
+
+    installPhase = ''
+      cp -r . $out
+    '';
+
+    dontPatchELF = true;
+  };
+}
diff --git a/pkgs/os-specific/serenity/libc.nix b/pkgs/os-specific/serenity/libc.nix
new file mode 100644
index 000000000000..055869bb6280
--- /dev/null
+++ b/pkgs/os-specific/serenity/libc.nix
@@ -0,0 +1,105 @@
+{ lib
+, stdenv
+, callPackage
+, runCommand
+, pkgsBuildBuild
+, buildPackages
+}:
+
+let
+  inherit (callPackage ./common.nix { }) src version;
+
+  cpuArch = stdenv.targetPlatform.parsed.cpu.name;
+in
+stdenv.mkDerivation rec {
+  inherit src version;
+  pname = "serenitylibc";
+
+  postPatch = ''
+    substituteInPlace Toolchain/CMake/GNUToolchain.txt.in \
+      --replace "gcc-ar" "ar" \
+      --replace "gcc-nm" "nm" \
+      --replace "gcc-ranlib" "ranlib"
+    echo "" > Userland/Libraries/LibC/stubs.cpp
+    echo "" > Tests/LibELF/CMakeLists.txt
+  '';
+
+  depsBuildBuild =
+    [
+      buildPackages.stdenv.cc
+      pkgsBuildBuild.cmake
+      pkgsBuildBuild.ninja
+    ]
+    ++ lib.optional stdenv.buildPlatform.isLinux buildPackages.libxcrypt;
+
+  # The default cmake configure phase sets CMAKE_INSTALL_* flags that interfere
+  # with expected paths
+  dontUseCmakeConfigure = true;
+  configurePhase = ''
+    runHook preConfigure
+
+    mkdir -p Toolchain/Local
+    ln -s ${stdenv.cc} Toolchain/Local/${cpuArch}
+
+    cmake -S Meta/CMake/Superbuild -B Build/superbuild-${cpuArch} -GNinja \
+      -DCMAKE_C_COMPILER=gcc \
+      -DCMAKE_CXX_COMPILER=g++ \
+      -DSERENITY_ARCH=${cpuArch} \
+      -DSERENITY_TOOLCHAIN=GNU \
+      -DENABLE_TIME_ZONE_DATABASE_DOWNLOAD=OFF \
+      -DENABLE_UNICODE_DATABASE_DOWNLOAD=OFF \
+      -DENABLE_PCI_IDS_DOWNLOAD=OFF \
+      -DENABLE_USB_IDS_DOWNLOAD=OFF \
+      -DENABLE_PNP_IDS_DOWNLOAD=OFF \
+      -DENABLE_CACERT_DOWNLOAD=OFF
+
+    runHook postConfigure
+  '';
+
+  ninjaFlagsArray = [ "-CBuild/superbuild-${cpuArch}" ];
+  enableParallelBuilding = true;
+
+  # Build system uses --sysroot=Build/<arch>/Root to specify location of crt
+  # libraries but the flag is unsupported in nixpkgs's ld-wrapper. Use -B as
+  # a workaround
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE+=" -B$(pwd)/Build/${cpuArch}/Root/usr/lib/"
+  '';
+  hardeningDisable = [ "fortify" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp Build/${cpuArch}/Root/usr/lib/{crt*,libc.*,libdl.*,libm.*,libpthread.*,libssp.*,libsystem.*,Loader.*} $out/lib
+    cp -r ${passthru.headers}/include $out/include
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    headers = runCommand "serenity-headers" {}
+      ''
+        cd ${src}
+        FILES=$(find \
+                AK \
+                Kernel/API \
+                Kernel/Arch \
+                Userland/Libraries/LibC \
+                -name '*.h' -print)
+        for header in $FILES; do
+          target=$(echo "$header" | sed -e "s|Userland/Libraries/LibC||")
+          mkdir -p "$(dirname "$out/include/$target")"
+          cp "$header" "$out/include/$target"
+        done
+      '';
+  };
+
+  meta = with lib; {
+    description = "Compatible C Library for SerenityOS";
+    homepage = "https://serenityos.org";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.serenity;
+  };
+}
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index cf6a55fec208..9151274407f1 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -80,7 +80,7 @@ in lib.init bootStages ++ [
              (hostPlatform.isLinux && !buildPlatform.isLinux)
              [ buildPackages.patchelf ]
         ++ lib.optional
-             (let f = p: !p.isx86 || builtins.elem p.libc [ "musl" "wasilibc" "relibc" ] || p.isiOS || p.isGenode;
+             (let f = p: !p.isx86 || builtins.elem p.libc [ "musl" "wasilibc" "relibc" ] || p.isiOS || p.isGenode || p.isSerenity;
                in f hostPlatform && !(f buildPlatform) )
              buildPackages.updateAutotoolsGnuConfigScriptsHook
         ;
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index cf194be92bd7..baeb40deaacb 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -145,7 +145,7 @@ let
 
       # Utility flags to test the type of platform.
       inherit (hostPlatform)
-        isDarwin isLinux isSunOS isCygwin isBSD isFreeBSD isOpenBSD
+        isDarwin isLinux isSunOS isCygwin isBSD isFreeBSD isOpenBSD isSerenity
         isi686 isx86_32 isx86_64
         is32bit is64bit
         isAarch32 isAarch64 isMips isBigEndian;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5282d4968775..2d48249b2322 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15247,7 +15247,7 @@ with pkgs;
 
         # just for stage static
         crossStageStatic = true;
-        langCC = false;
+        langCC = stdenv.targetPlatform.isSerenity;
         libcCross = libcCross1;
         targetPackages.stdenv.cc.bintools = binutilsNoLibc;
         enableShared = false;
@@ -20975,6 +20975,7 @@ with pkgs;
     inherit (stdenv.targetPlatform) libc;
   in     if libc == "msvcrt" then targetPackages.windows.mingw_w64_headers or windows.mingw_w64_headers
     else if libc == "nblibc" then targetPackages.netbsdCross.headers or netbsdCross.headers
+    else if libc == "serenity" then targetPackages.serenitylibc.headers or serenitylibc.headers
     else if libc == "libSystem" && stdenv.targetPlatform.isAarch64 then targetPackages.darwin.LibsystemCross or darwin.LibsystemCross
     else null;
 
@@ -20994,6 +20995,7 @@ with pkgs;
     else if name == "newlib-nano" then targetPackages.newlib-nanoCross or newlib-nanoCross
     else if name == "musl" then targetPackages.muslCross or muslCross
     else if name == "msvcrt" then targetPackages.windows.mingw_w64 or windows.mingw_w64
+    else if name == "serenity" then targetPackages.serenitylibc or serenitylibc
     else if name == "libSystem" then
       if stdenv.targetPlatform.useiOSPrebuilt
       then targetPackages.darwin.iosSdkPkgs.libraries or darwin.iosSdkPkgs.libraries
@@ -40876,6 +40878,10 @@ with pkgs;
     stdenv = crossLibcStdenv;
   };
 
+  serenitylibc = callPackage ../os-specific/serenity/libc.nix {
+    stdenv = crossLibcStdenv;
+  };
+
   omnisharp-roslyn = callPackage ../development/tools/omnisharp-roslyn { };
 
   wasmtime = callPackage ../development/interpreters/wasmtime {
