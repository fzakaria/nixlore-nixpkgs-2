From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpc: 3.2.0 -> unstable-2022-05-09
Date: Mon, 09 May 2022 16:45:54 +0000
Message-ID: <172218.patch.81aa0f6ce7f0@nixpkgs.nixlore.dev>
In-Reply-To: <172218@nixpkgs.nixlore.dev>
References: <172218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172218/commits/81aa0f6ce7f066d23bd2668dba267972b34deac4
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fpc/default.nix    |  30 ++---
 .../compilers/fpc/mark-paths.patch            | 109 ----------------
 ...-paths-for-substitution-in-postPatch.patch | 116 ++++++++++++++++++
 3 files changed, 132 insertions(+), 123 deletions(-)
 delete mode 100644 pkgs/development/compilers/fpc/mark-paths.patch
 create mode 100644 pkgs/development/compilers/fpc/patches/0001-mark-paths-for-substitution-in-postPatch.patch

diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
index 4721cac27834..e02701157091 100644
--- a/pkgs/development/compilers/fpc/default.nix
+++ b/pkgs/development/compilers/fpc/default.nix
@@ -1,31 +1,33 @@
-{ lib, stdenv, fetchurl, gawk }:
+{ callPackage, lib, stdenv, fetchurl, fetchFromGitLab, gawk }:
 
-let startFPC = import ./binary.nix { inherit stdenv fetchurl; }; in
+let startFPC = callPackage ./binary.nix { inherit stdenv; }; in
 
 stdenv.mkDerivation rec {
-  version = "3.2.0";
   pname = "fpc";
+  version = "unstable-2022-05-09";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/freepascal/fpcbuild-${version}.tar.gz";
-    sha256 = "0f38glyn3ffmqww432snhx2b8wyrq0yj1njkp4zh56lqrvm19fgr";
+  src = fetchFromGitLab {
+    owner = "freepascal.org";
+    repo = "fpc/source";
+    rev = "4add05c625395fec0a2eda897f3f3dec67f760bd";
+    sha256 = "sha256-kDR3pgV8IAK8NOJReUbXR28PHS3dyfj5EHYoWZZnX4Y=";
   };
 
-  buildInputs = [ startFPC gawk ];
-  glibc = stdenv.cc.libc.out;
-
-  # Patch paths for linux systems. Other platforms will need their own patches.
   patches = [
-    ./mark-paths.patch # mark paths for later substitution in postPatch
+    ./patches/0001-mark-paths-for-substitution-in-postPatch.patch
   ];
+
+  glibc = stdenv.cc.libc.out;
   postPatch = ''
     # substitute the markers set by the mark-paths patch
-    substituteInPlace fpcsrc/compiler/systems/t_linux.pas --subst-var-by dynlinker-prefix "${glibc}"
-    substituteInPlace fpcsrc/compiler/systems/t_linux.pas --subst-var-by syslibpath "${glibc}/lib"
+    substituteInPlace compiler/systems/t_linux.pas --subst-var-by dynlinker-prefix "${glibc}"
+    substituteInPlace compiler/systems/t_linux.pas --subst-var-by syslibpath "${glibc}/lib"
   '';
 
   makeFlags = [ "NOGDB=1" "FPC=${startFPC}/bin/fpc" ];
 
+  buildInputs = [ startFPC gawk ];
+
   installFlags = [ "INSTALL_PREFIX=\${out}" ];
 
   postInstall = ''
@@ -43,7 +45,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Free Pascal Compiler from a source distribution";
     homepage = "https://www.freepascal.org";
-    maintainers = [ maintainers.raskin ];
+    maintainers = with maintainers; [ raskin superherointj ];
     license = with licenses; [ gpl2 lgpl2 ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/development/compilers/fpc/mark-paths.patch b/pkgs/development/compilers/fpc/mark-paths.patch
deleted file mode 100644
index 707c5352de7f..000000000000
--- a/pkgs/development/compilers/fpc/mark-paths.patch
+++ /dev/null
@@ -1,109 +0,0 @@
-diff --git a/fpcsrc/compiler/systems/t_linux.pas b/fpcsrc/compiler/systems/t_linux.pas
-index a7398fb9..8e46fec0 100644
---- a/fpcsrc/compiler/systems/t_linux.pas
-+++ b/fpcsrc/compiler/systems/t_linux.pas
-@@ -135,13 +135,13 @@ begin
-       LibrarySearchPath.AddLibraryPath(sysrootpath,'=/usr/lib64',true);
-       { /lib64 should be the really first, so add it before everything else }
-       LibrarySearchPath.AddLibraryPath(sysrootpath,'=/lib',true);
--      LibrarySearchPath.AddLibraryPath(sysrootpath,'=/lib64',true);
-+      LibrarySearchPath.AddLibraryPath(sysrootpath,'=@syslibpath@',true);
- {$else}
- {$ifdef powerpc64}
-       if target_info.abi<>abi_powerpc_elfv2 then
--        LibrarySearchPath.AddLibraryPath(sysrootpath,'=/lib64;=/usr/lib64;=/usr/X11R6/lib64',true)
-+        LibrarySearchPath.AddLibraryPath(sysrootpath,'=/@syslibpath@;=/usr/lib64;=/usr/X11R6/lib64',true)
-       else
--        LibrarySearchPath.AddLibraryPath(sysrootpath,'=/lib64;=/usr/lib/powerpc64le-linux-gnu;=/usr/X11R6/powerpc64le-linux-gnu',true);
-+        LibrarySearchPath.AddLibraryPath(sysrootpath,'=/@syslibpath@;=/usr/lib/powerpc64le-linux-gnu;=/usr/X11R6/powerpc64le-linux-gnu',true);
- {$else powerpc64}
-       LibrarySearchPath.AddLibraryPath(sysrootpath,'=/lib;=/usr/lib;=/usr/X11R6/lib',true);
- {$endif powerpc64}
-@@ -164,7 +164,7 @@ begin
-       LibrarySearchPath.AddLibraryPath(sysrootpath,'=/usr/lib/i386-linux-gnu',true);
- {$endif i386}
- {$ifdef aarch64}
--      LibrarySearchPath.AddLibraryPath(sysrootpath,'=/usr/lib/aarch64-linux-gnu',true);
-+      LibrarySearchPath.AddLibraryPath(sysrootpath,'=@syslibpath@',true);
- {$endif aarch64}
- {$ifdef powerpc}
-       LibrarySearchPath.AddLibraryPath(sysrootpath,'=/usr/lib/powerpc-linux-gnu',true);
-@@ -185,53 +185,53 @@ begin
- end;
- 
- {$ifdef m68k}
--  const defdynlinker='/lib/ld.so.1';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld.so.1';
- {$endif m68k}
- 
- {$ifdef i386}
--  const defdynlinker='/lib/ld-linux.so.2';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.2';
- {$endif}
- 
- {$ifdef x86_64}
--  const defdynlinker='/lib64/ld-linux-x86-64.so.2';
-+  const defdynlinker='@dynlinker-prefix@/lib64/ld-linux-x86-64.so.2';
- {$endif x86_64}
- 
- {$ifdef sparc}
--  const defdynlinker='/lib/ld-linux.so.2';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.2';
- {$endif sparc}
- 
- {$ifdef powerpc}
--  const defdynlinker='/lib/ld.so.1';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld.so.1';
- {$endif powerpc}
- 
- {$ifdef powerpc64}
--  const defdynlinkerv1='/lib64/ld64.so.1';
--  const defdynlinkerv2='/lib64/ld64.so.2';
-+  const defdynlinkerv1='@dynlinker-prefix@/lib64/ld64.so.1';
-+  const defdynlinkerv2='@dynlinker-prefix@/lib64/ld64.so.2';
-   var defdynlinker: string;
- {$endif powerpc64}
- 
- {$ifdef arm}
- {$ifdef FPC_ARMHF}
--  const defdynlinker='/lib/ld-linux-armhf.so.3';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld-linux-armhf.so.3';
- {$else FPC_ARMHF}
- {$ifdef FPC_ARMEL}
--  const defdynlinker='/lib/ld-linux.so.3';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.3';
- {$else FPC_ARMEL}
--  const defdynlinker='/lib/ld-linux.so.2';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.2';
- {$endif FPC_ARMEL}
- {$endif FPC_ARMHF}
- {$endif arm}
- 
- {$ifdef aarch64}
--const defdynlinker='/lib/ld-linux-aarch64.so.1';
-+const defdynlinker='@dynlinker-prefix@/lib/ld-linux-aarch64.so.1';
- {$endif aarch64}
- 
- {$ifdef mips}
--  const defdynlinker='/lib/ld.so.1';
-+  const defdynlinker='@dynlinker-prefix@/lib/ld.so.1';
- {$endif mips}
- 
- {$ifdef sparc64}
--  const defdynlinker='/lib64/ld-linux.so.2';
-+  const defdynlinker='@dynlinker-prefix@/lib64/ld-linux.so.2';
- {$endif sparc64}
- 
- 
-@@ -266,9 +266,9 @@ begin
-       libctype:=uclibc;
-     end
- {$ifdef i386}
--  else if FileExists(sysrootpath+'/lib/ld-linux.so.1',false) then
-+  else if FileExists(sysrootpath+'@dynlinker-prefix@/lib/ld-linux.so.1',false) then
-     begin
--      DynamicLinker:='/lib/ld-linux.so.1';
-+      DynamicLinker:='@dynlinker-prefix@/lib/ld-linux.so.1';
-       libctype:=glibc2;
-     end
- {$endif i386}
diff --git a/pkgs/development/compilers/fpc/patches/0001-mark-paths-for-substitution-in-postPatch.patch b/pkgs/development/compilers/fpc/patches/0001-mark-paths-for-substitution-in-postPatch.patch
new file mode 100644
index 000000000000..eeb22a2a5e6e
--- /dev/null
+++ b/pkgs/development/compilers/fpc/patches/0001-mark-paths-for-substitution-in-postPatch.patch
@@ -0,0 +1,116 @@
+From e902698a4ff414fff1a1086a60e40387aa561dd4 Mon Sep 17 00:00:00 2001
+From: superherointj <5861043+superherointj@users.noreply.github.com>
+Date: Mon, 9 May 2022 12:01:18 -0300
+Subject: [PATCH] fpc: mark paths for substitution in postPatch
+
+
+diff --git a/compiler/systems/t_linux.pas b/compiler/systems/t_linux.pas
+index febd93d8ac..dc03f02b52 100644
+--- a/compiler/systems/t_linux.pas
++++ b/compiler/systems/t_linux.pas
+@@ -126,6 +126,8 @@ procedure SetupLibrarySearchPath;
+ begin
+   if not Dontlinkstdlibpath Then
+     begin
++      LibrarySearchPath.AddLibraryPath(sysrootpath,'=@syslibpath@',true);
++
+ {$ifdef x86_64}
+       { some linuxes might not have the lib64 variants (Arch, LFS }
+       { don't use PathExists checks, as we need to take sysroots and
+@@ -210,65 +212,65 @@ procedure SetupLibrarySearchPath;
+ end;
+ 
+ {$ifdef m68k}
+-  const defdynlinker='/lib/ld.so.1';
++  const defdynlinker='@dynlinker-prefix@/lib/ld.so.1';
+ {$endif m68k}
+ 
+ {$ifdef i386}
+-  const defdynlinker='/lib/ld-linux.so.2';
++  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.2';
+ {$endif}
+ 
+ {$ifdef x86_64}
+-  const defdynlinker='/lib64/ld-linux-x86-64.so.2';
++  const defdynlinker='@dynlinker-prefix@/lib64/ld-linux-x86-64.so.2';
+ {$endif x86_64}
+ 
+ {$ifdef sparc}
+-  const defdynlinker='/lib/ld-linux.so.2';
++  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.2';
+ {$endif sparc}
+ 
+ {$ifdef powerpc}
+-  const defdynlinker='/lib/ld.so.1';
++  const defdynlinker='@dynlinker-prefix@/lib/ld.so.1';
+ {$endif powerpc}
+ 
+ {$ifdef powerpc64}
+-  const defdynlinkerv1='/lib64/ld64.so.1';
+-  const defdynlinkerv2='/lib64/ld64.so.2';
++  const defdynlinkerv1='@dynlinker-prefix@/lib64/ld64.so.1';
++  const defdynlinkerv2='@dynlinker-prefix@/lib64/ld64.so.2';
+   var defdynlinker: string;
+ {$endif powerpc64}
+ 
+ {$ifdef arm}
+ {$ifdef FPC_ARMHF}
+-  const defdynlinker='/lib/ld-linux-armhf.so.3';
++  const defdynlinker='@dynlinker-prefix@/lib/ld-linux-armhf.so.3';
+ {$else FPC_ARMHF}
+ {$ifdef FPC_ARMEL}
+-  const defdynlinker='/lib/ld-linux.so.3';
++  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.3';
+ {$else FPC_ARMEL}
+-  const defdynlinker='/lib/ld-linux.so.2';
++  const defdynlinker='@dynlinker-prefix@/lib/ld-linux.so.2';
+ {$endif FPC_ARMEL}
+ {$endif FPC_ARMHF}
+ {$endif arm}
+ 
+ {$ifdef aarch64}
+-const defdynlinker='/lib/ld-linux-aarch64.so.1';
++const defdynlinker='@dynlinker-prefix@/lib/ld-linux-aarch64.so.1';
+ {$endif aarch64}
+ 
+ {$ifdef mips}
+-  const defdynlinker='/lib/ld.so.1';
++  const defdynlinker='@dynlinker-prefix@/lib/ld.so.1';
+ {$endif mips}
+ 
+ {$ifdef sparc64}
+-  const defdynlinker='/lib64/ld-linux.so.2';
++  const defdynlinker='@dynlinker-prefix@/lib64/ld-linux.so.2';
+ {$endif sparc64}
+ 
+ {$ifdef riscv32}
+-  const defdynlinker='/lib32/ld.so.1';
++  const defdynlinker='@dynlinker-prefix@/lib32/ld.so.1';
+ {$endif riscv32}
+ 
+ {$ifdef riscv64}
+-  const defdynlinker='/lib/ld-linux-riscv64-lp64d.so.1';
++  const defdynlinker='@dynlinker-prefix@/lib/ld-linux-riscv64-lp64d.so.1';
+ {$endif riscv64}
+ 
+ {$ifdef xtensa}
+-  const defdynlinker='/lib/ld.so.1';
++  const defdynlinker='@dynlinker-prefix@/lib/ld.so.1';
+ {$endif xtensa}
+ 
+ 
+@@ -303,9 +305,9 @@ procedure SetupDynlinker(out DynamicLinker:string;out libctype:TLibcType);
+       libctype:=uclibc;
+     end
+ {$ifdef i386}
+-  else if FileExists(sysrootpath+'/lib/ld-linux.so.1',false) then
++  else if FileExists(sysrootpath+'@dynlinker-prefix@/lib/ld-linux.so.1',false) then
+     begin
+-      DynamicLinker:='/lib/ld-linux.so.1';
++      DynamicLinker:='@dynlinker-prefix@/lib/ld-linux.so.1';
+       libctype:=glibc2;
+     end
+ {$endif i386}
+-- 
+2.36.0
+
