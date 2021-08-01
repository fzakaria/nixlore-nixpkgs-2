From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] glibc: Fix evaluation when using gccNg
Date: Sun, 01 Aug 2021 18:21:26 +0000
Message-ID: <132343.patch.85dcd96706eb@nixpkgs.nixlore.dev>
In-Reply-To: <132343@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343/commits/85dcd96706eb9f1c79533d26852742b7d791763f
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a still a build failure, but I am going to just use Musl and
ignore this for now.
---
 pkgs/development/compilers/gcc-ng/11/libgcc/default.nix | 6 ++++--
 pkgs/top-level/all-packages.nix                         | 9 +++++----
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix b/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix
index 0bec3e837169..28dcc1202383 100644
--- a/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv, buildPackages
 , gcc_src, version
-, glibc
 , autoreconfHook269, libiberty
 }:
 
@@ -172,7 +171,10 @@ stdenv.mkDerivation rec {
 
     "--with-system-zlib"
   ] ++ lib.optional (stdenv.hostPlatform.libc == "glibc")
-       "--with-glibc-version=${glibc.version}";
+       # Cheat and use previous stage's glibc to avoid infinite recursion. As
+       # of GCC 11, libgcc only cares if the version is greater than 2.19,
+       # which is quite ancient, so this little lie should be fine.
+       "--with-glibc-version=${buildPackages.glibc.version}";
 
   configurePlatforms = [ "build" "host" ];
   configureFlags = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e48b1ffb0305..1a25af714a5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11049,13 +11049,14 @@ with pkgs;
     stripped = false;
   }));
 
-  gccCrossLibcStdenv = overrideCC stdenv buildPackages.gccCrossStageStatic;
+  gccCrossLibcStdenv =
+    if stdenv.hostPlatform.useGccNg or false
+    then overrideCC stdenv buildPackages.gccNgPackages.gccNoLibc
+    else overrideCC stdenv buildPackages.gccCrossStageStatic;
 
   crossLibcStdenv =
     if stdenv.hostPlatform.useLLVM or false || stdenv.hostPlatform.isDarwin
-      then overrideCC stdenv buildPackages.llvmPackages.clangNoLibc
-    else if stdenv.hostPlatform.useGccNg or false
-      then overrideCC stdenv buildPackages.gccNgPackages.gccNoLibc
+    then overrideCC stdenv buildPackages.llvmPackages.clangNoLibc
     else gccCrossLibcStdenv;
 
   # The GCC used to build libc for the target platform. Normal gccs will be
