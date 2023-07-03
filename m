From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gccWithoutTargetLibc: if glibc, enable threads and pass headers
Date: Mon, 03 Jul 2023 03:04:17 +0000
Message-ID: <241208.patch.5c0dae2e6908@nixpkgs.nixlore.dev>
In-Reply-To: <241208@nixpkgs.nixlore.dev>
References: <241208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241208/commits/5c0dae2e6908512b00c5f4cba093683248028a14
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If ${targetPackages.glibc}/include/stdio.h does not exist during the
configurePhase of pkgsCross.*.gcc.libgcc, the stack unwinder will be
silently disabled.  The resulting libgcc_s.so will deliberately
crash any process which attempts to use `pthread_cleanup_push()` or
similar calls.

Closes #213453
---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 7 +++++--
 pkgs/top-level/all-packages.nix                           | 5 +++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index a60a3380ea25..2bab5db8ee7f 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -62,16 +62,19 @@ let
     ++ (if withoutTargetLibc then [
       "--disable-libssp"
       "--disable-nls"
+    ] ++ lib.optionals (targetPlatform.libc != "glibc") [
       "--without-headers"
       "--disable-threads"
+    ] ++ [
       "--disable-libgomp"
       "--disable-libquadmath"
       (lib.enableFeature enableShared "shared")
       "--disable-libatomic" # requires libc
       "--disable-decimal-float" # requires libc
       "--disable-libmpx" # requires libc
-    ] ++ lib.optionals crossMingw [
+    ] ++ lib.optionals (crossMingw || targetPlatform.libc == "glibc") [
       "--with-headers=${lib.getDev libcCross}/include"
+    ] ++ lib.optionals crossMingw [
       "--with-gcc"
       "--with-gnu-as"
       "--with-gnu-ld"
@@ -112,7 +115,7 @@ let
       "--with-mpfr-lib=${mpfr.out}/lib"
       "--with-mpc=${libmpc}"
     ]
-    ++ lib.optionals (!withoutTargetLibc) [
+    ++ lib.optionals (!withoutTargetLibc || (targetPlatform.libc == "glibc" && libcCross!=null)) [
       (if libcCross == null
        then "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
        else "--with-native-system-header-dir=${lib.getDev libcCross}${libcCross.incdir or "/include"}")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b5cb24cc115..6256095bd666 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21026,6 +21026,11 @@ with pkgs;
   in     if libc == "msvcrt" then targetPackages.windows.mingw_w64_headers or windows.mingw_w64_headers
     else if libc == "nblibc" then targetPackages.netbsdCross.headers or netbsdCross.headers
     else if libc == "libSystem" && stdenv.targetPlatform.isAarch64 then targetPackages.darwin.LibsystemCross or darwin.LibsystemCross
+    # If ${targetPackages.glibc}/include/stdio.h does not exist during the
+    # configurePhase of pkgsCross.*.gcc.libgcc, the stack unwinder will be
+    # silently disabled.  The resulting libgcc_s.so will deliberately crash any
+    # process which attempts to use `pthread_cleanup_push()` or similar calls.
+    else if libc == "glibc" then targetPackages.glibcHeaders or glibcHeaders
     else null;
 
   # We can choose:
