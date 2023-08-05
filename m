From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] glibc: 2.37-39 -> 2.38-0
Date: Sat, 05 Aug 2023 21:36:04 +0000
Message-ID: <247401.patch.e86152986c6e@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401/commits/e86152986c6e6c563ced037c91403318d5a8b447
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://sourceware.org/pipermail/libc-alpha/2023-July/150524.html

So far this looks surprisingly good, I managed to build the stdenv
on `aarch64-linux` and got up to building `zfs` and `nix` on `x86_64-linux`.

The patchset is still empty because the latest commit on the release branch is
the one the 2.38 tag points to. I added an empty file though to keep
things consistent.

Also applied the new version of the DT_HASH fix from ArchLinux[1]. This
one's a way easier version than before because it doesn't contain the
autoconf changes, but only hardcodes the desired ld flags. It was
already confirmed that this patch is sufficient to fix the underlying
problem[2].

[1] https://gitlab.archlinux.org/archlinux/packaging/packages/glibc/-/commit/e54d98e2d1aae4930ecad9404ef12234922d9dfd#7b1bfda0391ff4c2662e04a5e193c37e233a0738
[2] https://github.com/ValveSoftware/Proton/issues/6051#issuecomment-1666055553
---
 .../libraries/glibc/2.37-master.patch.gz      | Bin 54452 -> 0 bytes
 .../libraries/glibc/2.38-master.patch.gz      | Bin 0 -> 20 bytes
 pkgs/development/libraries/glibc/common.nix   |  26 +--
 .../libraries/glibc/reenable_DT_HASH.patch    | 149 ++----------------
 4 files changed, 30 insertions(+), 145 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibc/2.37-master.patch.gz
 create mode 100644 pkgs/development/libraries/glibc/2.38-master.patch.gz

diff --git a/pkgs/development/libraries/glibc/2.37-master.patch.gz b/pkgs/development/libraries/glibc/2.37-master.patch.gz
deleted file mode 100644
index 16a52753cbdfbd086a92236239ff257b7dff41ba..0000000000000000000000000000000000000000
GIT binary patch
literal 0
HcmV?d00001

literal 54452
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

diff --git a/pkgs/development/libraries/glibc/2.38-master.patch.gz b/pkgs/development/libraries/glibc/2.38-master.patch.gz
new file mode 100644
index 0000000000000000000000000000000000000000..d4b9926df0b7defceb6caf0b474c4a190c5ca8f0
GIT binary patch
literal 20
Scmb2|=3oE;CT3<31;zjkxB$BV

literal 0
HcmV?d00001

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 32bfa45ce990..d141af3a795b 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -43,9 +43,9 @@
 } @ args:
 
 let
-  version = "2.37";
-  patchSuffix = "-39";
-  sha256 = "sha256-Ilfv8RGhgV109GhW2q9AsBnB5VMVbGnUi6DL/Bu5GkM=";
+  version = "2.38";
+  patchSuffix = "-0";
+  sha256 = "sha256-+4KZiZiyspllRnvBtp0VLpwwfSzzAcnq+0VVt3DvP9I=";
 in
 
 assert withLinuxHeaders -> linuxHeaders != null;
@@ -59,14 +59,14 @@ stdenv.mkDerivation ({
   patches =
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
-          $ git fetch --all -p && git checkout origin/release/2.37/master && git describe
-          glibc-2.37-39-g6529a7466c
-          $ git show --minimal --reverse glibc-2.37.. | gzip -9n --rsyncable - > 2.37-master.patch.gz
+          $ git fetch --all -p && git checkout origin/release/2.38/master && git describe
+          glibc-2.38
+          $ git show --minimal --reverse glibc-2.38.. | gzip -9n --rsyncable - > 2.38-master.patch.gz
 
          To compare the archive contents zdiff can be used.
-          $ zdiff -u 2.37-master.patch.gz ../nixpkgs/pkgs/development/libraries/glibc/2.37-master.patch.gz
+          $ zdiff -u 2.38-master.patch.gz ../nixpkgs/pkgs/development/libraries/glibc/2.38-master.patch.gz
        */
-      ./2.37-master.patch.gz
+      ./2.38-master.patch.gz
 
       /* Allow NixOS and Nix to handle the locale-archive. */
       ./nix-locale-archive.patch
@@ -89,10 +89,11 @@ stdenv.mkDerivation ({
 
       ./0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
 
-      /* Patch derived from archlinux (at the time of adding they're at 2.37),
-         https://github.com/archlinux/svntogit-packages/blob/packages/glibc/trunk/reenable_DT_HASH.patch
+      /* Patch derived from archlinux,
+         https://gitlab.archlinux.org/archlinux/packaging/packages/glibc/-/blob/e54d98e2d1aae4930ecad9404ef12234922d9dfd/reenable_DT_HASH.patch
 
-        See https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1233802991 for context.
+         See also https://github.com/ValveSoftware/Proton/issues/6051
+         & https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1233802991
       */
       ./reenable_DT_HASH.patch
     ]
@@ -135,6 +136,7 @@ stdenv.mkDerivation ({
       "--enable-bind-now"
       (lib.withFeatureAs withLinuxHeaders "headers" "${linuxHeaders}/include")
       (lib.enableFeature profilingLibraries "profile")
+      "--enable-fortify-source"
     ] ++ lib.optionals (stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64) [
       # This feature is currently supported on
       # i386, x86_64 and x32 with binutils 2.29 or later,
@@ -159,7 +161,7 @@ stdenv.mkDerivation ({
       "libc_cv_as_needed=no"
     ]
     ++ lib.optional withGd "--with-gd"
-    ++ lib.optional (!withLibcrypt) "--disable-crypt";
+    ++ lib.optional withLibcrypt "--enable-crypt";
 
   makeFlags = (args.makeFlags or []) ++ [
     "OBJCOPY=${stdenv.cc.targetPrefix}objcopy"
diff --git a/pkgs/development/libraries/glibc/reenable_DT_HASH.patch b/pkgs/development/libraries/glibc/reenable_DT_HASH.patch
index f828b011bd9f..87a2329d8240 100644
--- a/pkgs/development/libraries/glibc/reenable_DT_HASH.patch
+++ b/pkgs/development/libraries/glibc/reenable_DT_HASH.patch
@@ -1,145 +1,28 @@
-From e47de5cb2d4dbecb58f569ed241e8e95c568f03c Mon Sep 17 00:00:00 2001
-From: Florian Weimer <fweimer@redhat.com>
-Date: Fri, 29 Apr 2022 16:37:51 +0200
-Subject: [PATCH] Do not use --hash-style=both for building glibc shared
- objects
+From 31915e55f9c34f6137ab1c5ac002375a2d5d4589 Mon Sep 17 00:00:00 2001
+From: Frederik Schwan <frederik.schwan@linux.com>
+Date: Fri, 4 Aug 2023 15:19:57 +0200
+Subject: [PATCH] force --hash-style=both to keep compatibility with old niche
+ software
 
-The comment indicates that --hash-style=both was used to maintain
-compatibility with static dlopen, but we had many internal ABI
-changes since then, so this compatiblity does not add value anymore.
-
-Reviewed-by: Carlos O'Donell <carlos@redhat.com>
 ---
- Makeconfig     |  9 +++++++++
- Makerules      |  7 +++++++
- config.make.in |  1 +
- configure      | 28 ++++++++++++++++++++++++++++
- configure.ac   | 16 ++++++++++++++++
- 5 files changed, 61 insertions(+)
+ Makeconfig | 4 ++++
+ 1 file changed, 4 insertions(+)
 
-diff --git b/Makeconfig a/Makeconfig
-index 760f14e92f..0aa5fb0099 100644
---- b/Makeconfig
-+++ a/Makeconfig
-@@ -362,6 +362,15 @@ relro-LDFLAGS = -Wl,-z,relro
+diff --git a/Makeconfig b/Makeconfig
+index 77d7fd14df..2ae67c4beb 100644
+--- a/Makeconfig
++++ b/Makeconfig
+@@ -378,6 +378,10 @@ relro-LDFLAGS = -Wl,-z,relro
  LDFLAGS.so += $(relro-LDFLAGS)
  LDFLAGS-rtld += $(relro-LDFLAGS)
  
-+ifeq (yes,$(have-hash-style))
-+# For the time being we unconditionally use 'both'.  At some time we
-+# should declare statically linked code as 'out of luck' and compile
-+# with --hash-style=gnu only.
 +hashstyle-LDFLAGS = -Wl,--hash-style=both
 +LDFLAGS.so += $(hashstyle-LDFLAGS)
 +LDFLAGS-rtld += $(hashstyle-LDFLAGS)
-+endif
-+
- ifeq (no,$(build-pie-default))
- pie-default = $(no-pie-ccflag)
- else # build-pie-default
-diff --git b/Makerules a/Makerules
-index 354528b8c7..428464f092 100644
---- b/Makerules
-+++ a/Makerules
-@@ -557,6 +557,13 @@ $(common-objpfx)shlib.lds: $(common-objpfx)config.make $(..)Makerules
- 		  -Wl,--verbose 2>/dev/null | \
- 	  sed > $@T \
- 	      -e '/^=========/,/^=========/!d;/^=========/d' \
-+	      $(if $(filter yes,$(have-hash-style)), \
-+		   -e 's/^.*\.gnu\.hash[ 	]*:.*$$/  .note.ABI-tag : { *(.note.ABI-tag) } &/' \
-+		   -e '/^[ 	]*\.hash[ 	]*:.*$$/{h;d;}' \
-+		   -e '/DATA_SEGMENT_ALIGN/{H;g}' \
-+		, \
-+		   -e 's/^.*\.hash[ 	]*:.*$$/  .note.ABI-tag : { *(.note.ABI-tag) } &/' \
-+	       ) \
- 	      -e 's/^.*\*(\.dynbss).*$$/& \
- 		 PROVIDE(__start___libc_freeres_ptrs = .); \
- 		 *(__libc_freeres_ptrs) \
-diff --git b/config.make.in a/config.make.in
-index fff4c78dd0..bf728c71c0 100644
---- b/config.make.in
-+++ a/config.make.in
-@@ -70,6 +70,7 @@ have-libcap = @have_libcap@
- have-cc-with-libunwind = @libc_cv_cc_with_libunwind@
- fno-unit-at-a-time = @fno_unit_at_a_time@
- bind-now = @bindnow@
-+have-hash-style = @libc_cv_hashstyle@
- use-default-link = @use_default_link@
- have-cxx-thread_local = @libc_cv_cxx_thread_local@
- have-loop-to-function = @libc_cv_cc_loop_to_function@
-diff --git b/configure a/configure
-index 716dc041b6..5a730dc5fc 100755
---- b/configure
-+++ a/configure
-@@ -622,6 +622,7 @@ libc_cv_cc_nofma
- libc_cv_mtls_dialect_gnu2
- fno_unit_at_a_time
- libc_cv_has_glob_dat
-+libc_cv_hashstyle
- libc_cv_fpie
- libc_cv_z_execstack
- ASFLAGS_config
-@@ -6193,6 +6194,33 @@ $as_echo "$libc_cv_fpie" >&6; }
- 
- 
- 
-+{ $as_echo "$as_me:${as_lineno-$LINENO}: checking for --hash-style option" >&5
-+$as_echo_n "checking for --hash-style option... " >&6; }
-+if ${libc_cv_hashstyle+:} false; then :
-+  $as_echo_n "(cached) " >&6
-+else
-+  cat > conftest.c <<EOF
-+int _start (void) { return 42; }
-+EOF
-+if { ac_try='${CC-cc} $CFLAGS $CPPFLAGS $LDFLAGS $no_ssp
-+			    -fPIC -shared -o conftest.so conftest.c
-+			    -Wl,--hash-style=both -nostdlib 1>&5'
-+  { { eval echo "\"\$as_me\":${as_lineno-$LINENO}: \"$ac_try\""; } >&5
-+  (eval $ac_try) 2>&5
-+  ac_status=$?
-+  $as_echo "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
-+  test $ac_status = 0; }; }
-+then
-+  libc_cv_hashstyle=yes
-+else
-+  libc_cv_hashstyle=no
-+fi
-+rm -f conftest*
-+fi
-+{ $as_echo "$as_me:${as_lineno-$LINENO}: result: $libc_cv_hashstyle" >&5
-+$as_echo "$libc_cv_hashstyle" >&6; }
-+
-+
- { $as_echo "$as_me:${as_lineno-$LINENO}: checking for GLOB_DAT reloc" >&5
- $as_echo_n "checking for GLOB_DAT reloc... " >&6; }
- if ${libc_cv_has_glob_dat+:} false; then :
-diff --git b/configure.ac a/configure.ac
-index d08ad4d64e..a045f6608e 100644
---- b/configure.ac
-+++ a/configure.ac
-@@ -1360,6 +1360,22 @@ LIBC_TRY_CC_OPTION([-fpie], [libc_cv_fpie=yes], [libc_cv_fpie=no])
- 
- AC_SUBST(libc_cv_fpie)
- 
-+AC_CACHE_CHECK(for --hash-style option,
-+	       libc_cv_hashstyle, [dnl
-+cat > conftest.c <<EOF
-+int _start (void) { return 42; }
-+EOF
-+if AC_TRY_COMMAND([${CC-cc} $CFLAGS $CPPFLAGS $LDFLAGS $no_ssp
-+			    -fPIC -shared -o conftest.so conftest.c
-+			    -Wl,--hash-style=both -nostdlib 1>&AS_MESSAGE_LOG_FD])
-+then
-+  libc_cv_hashstyle=yes
-+else
-+  libc_cv_hashstyle=no
-+fi
-+rm -f conftest*])
-+AC_SUBST(libc_cv_hashstyle)
 +
- AC_CACHE_CHECK(for GLOB_DAT reloc,
- 	       libc_cv_has_glob_dat, [dnl
- cat > conftest.c <<EOF
+ # Linker options to enable and disable DT_RELR.
+ ifeq ($(have-dt-relr),yes)
+ dt-relr-ldflag = -Wl,-z,pack-relative-relocs
 -- 
-2.37.1
+2.41.0
 
