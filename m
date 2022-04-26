From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gcc: backport cda41ce0 from gcc 11.1.0 if isPower64 && isMusl
Date: Tue, 26 Apr 2022 10:13:59 +0000
Message-ID: <170402.patch.94a8f3ebf11e@nixpkgs.nixlore.dev>
In-Reply-To: <170402@nixpkgs.nixlore.dev>
References: <170402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170402/commits/94a8f3ebf11e628493535ee953dcbb6f459ce8f2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bug in libgcc which manifests when building static binaries using
musl-libc was fixed in gcc 11.1.0, but the fix has not been backported
to gcc 10.  This commit cherry-picks the commit from upstream and
applies it in the case (isPower64 && isMusl) where it matters:

  https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=cda41ce0e8414aec59e6b9fbe645d96e6e8193e2
---
 .../gcc/10/backport-libgcc-fix-PR97653.patch  | 75 +++++++++++++++++++
 pkgs/development/compilers/gcc/10/default.nix |  1 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc/10/backport-libgcc-fix-PR97653.patch

diff --git a/pkgs/development/compilers/gcc/10/backport-libgcc-fix-PR97653.patch b/pkgs/development/compilers/gcc/10/backport-libgcc-fix-PR97653.patch
new file mode 100644
index 000000000000..ee0318eecf0a
--- /dev/null
+++ b/pkgs/development/compilers/gcc/10/backport-libgcc-fix-PR97653.patch
@@ -0,0 +1,75 @@
+This patch is included upstream in gcc 11.1.0 and later:
+
+  https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=cda41ce0e8414aec59e6b9fbe645d96e6e8193e2
+
+From cda41ce0e8414aec59e6b9fbe645d96e6e8193e2 Mon Sep 17 00:00:00 2001
+From: Jakub Jelinek <jakub@redhat.com>
+Date: Sat, 3 Apr 2021 10:05:32 +0200
+Subject: [PATCH] rs6000: Fix up libgcc ABI when built with
+ --with-long-double-format=ieee [PR97653]
+
+__floatunditf and __fixtfdi and a couple of other libgcc{.a,_s.so}
+entrypoints for backwards compatibility should mean IBM double double
+handling (i.e. IFmode), gcc emits such calls for that format and
+form IEEE long double emits *kf* instead.
+When gcc is configured without --with-long-double-format=ieee ,
+everything is fine, but when it is not, we need to compile those
+libgcc sources with -mno-gnu-attribute -mabi=ibmlongdouble.
+The following snippet in libgcc/config/rs6000/t-linux was attempting
+to ensure that, and for some routines it works fine (e.g. for _powitf2).
+But, due to 4 different types of bugs it doesn't work for most of those
+functions, which means that in --with-long-double-format=ieee
+configured gcc those *tf* entrypoints instead handle the long double
+arguments as if they were KFmode.
+
+The bugs are:
+1) the first few objs properly use $(objext) as suffix, but
+   several other contain a typo and use $(object) instead,
+   which is a variable that isn't set to anything, so we don't
+   add .o etc. extensions
+2) while unsigned fix are properly called _fixuns*, unsigned float
+   are called _floatun* (without s), but the var was using there
+   the extra s and so didn't match
+3) the variable didn't cover any of the TF <-> TI conversions,
+   only TF <-> DI conversions
+4) nothing in libgcc_s.so was handled, as those object files are
+   called *_s.o rather than *.o and IBM128_SHARED_OBJS used wrong
+   syntax of the GNU make substitution reference, which should be
+   $(var:a=b) standing for $(patsubst a,b,$(var)) but it used
+   $(var:a:b) instead
+
+2021-04-03  Jakub Jelinek  <jakub@redhat.com>
+
+	PR target/97653
+	* config/rs6000/t-linux (IBM128_STATIC_OBJS): Fix spelling, use
+	$(objext) instead of $(object).  Use _floatunditf instead of
+	_floatunsditf.  Add tf <-> ti conversion objects.
+	(IBM128_SHARED_OBJS): Use proper substitution reference syntax.
+---
+ libgcc/config/rs6000/t-linux | 10 ++++++----
+ 1 file changed, 6 insertions(+), 4 deletions(-)
+
+diff --git a/libgcc/config/rs6000/t-linux b/libgcc/config/rs6000/t-linux
+index 72e9c2770a6..500210ddaf2 100644
+--- a/libgcc/config/rs6000/t-linux
++++ b/libgcc/config/rs6000/t-linux
+@@ -11,10 +11,12 @@ HOST_LIBGCC2_CFLAGS += -mno-minimal-toc
+ # the IBM extended double format.  Also turn off gnu attributes on the static
+ # modules.
+ IBM128_STATIC_OBJS	= ibm-ldouble$(objext) _powitf2$(objext) \
+-			  ppc64-fp$(objext) _divtc3$(object) _multc3$(object) \
+-			  _fixtfdi$(object) _fixunstfdi$(object) \
+-	                  _floatditf$(objext) _floatunsditf$(objext)
+-IBM128_SHARED_OBJS	= $(IBM128_STATIC_OBJS:$(objext):_s$(objext))
++			  ppc64-fp$(objext) _divtc3$(objext) _multc3$(objext) \
++			  _fixtfdi$(objext) _fixunstfdi$(objext) \
++	                  _floatditf$(objext) _floatunditf$(objext) \
++			  _fixtfti$(objext) _fixunstfti$(objext) \
++	                  _floattitf$(objext) _floatuntitf$(objext)
++IBM128_SHARED_OBJS	= $(IBM128_STATIC_OBJS:$(objext)=_s$(objext))
+ IBM128_OBJS		= $(IBM128_STATIC_OBJS) $(IBM128_SHARED_OBJS)
+ 
+ IBM128_CFLAGS		= -Wno-psabi -mabi=ibmlongdouble -mno-gnu-attribute
+-- 
+2.27.0
+
diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
index 88d4831812fd..d436323c5bb7 100644
--- a/pkgs/development/compilers/gcc/10/default.nix
+++ b/pkgs/development/compilers/gcc/10/default.nix
@@ -67,6 +67,7 @@ let majorVersion = "10";
       ++ optional langAda ../gnat-cflags.patch
       ++ optional langFortran ../gfortran-driving.patch
       ++ optional (targetPlatform.libc == "musl" && targetPlatform.isPower) ../ppc-musl.patch
+      ++ optional (targetPlatform.isMusl         && targetPlatform.isPower64) ./backport-libgcc-fix-PR97653.patch
 
       # Obtain latest patch with ../update-mcfgthread-patches.sh
       ++ optional (!crossStageStatic && targetPlatform.isMinGW) ./Added-mcf-thread-model-support-from-mcfgthread.patch
