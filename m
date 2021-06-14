From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: fix cross-compilation
Date: Mon, 14 Jun 2021 19:12:27 +0000
Message-ID: <104778.c860927141@nixpkgs.nixlore.dev>
In-Reply-To: <104778@nixpkgs.nixlore.dev>
References: <104778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104778#issuecomment-860927141
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some things I've found:

AC_CHECK_FILE must be replaced with something like `test -f` to check if the file exists. It doesn't support cross-compiling, even though it sounds logical that it would: https://www.gnu.org/software/autoconf/manual/autoconf-2.69/html_node/Files.html. That's a simple enough patch (this should do it, I think):
```patch
diff --git a/configure.in b/configure.in
index c3602a7..51bec73 100644
--- a/configure.in
+++ b/configure.in
@@ -652,11 +652,15 @@ AC_MSG_RESULT($PREFORTH)
 #echo "machine='$machine'"
 
 dnl AC_CHECK_PROG(asm_fs,asm.fs,arch/$machine/asm.fs,,$srcdir/arch/$machine)
-AC_CHECK_FILE($srcdir/arch/$machine/asm.fs,[asm_fs=arch/$machine/asm.fs],)
+if test -f "$srcdir/arch/$machine/asm.fs"; then
+  asm_fs=arch/$machine/asm.fs
+fi
 AC_SUBST(asm_fs)
 
 dnl AC_CHECK_PROG(disasm_fs,disasm.fs,arch/$machine/disasm.fs,,$srcdir/arch/$machine)
-AC_CHECK_FILE($srcdir/arch/$machine/disasm.fs,[disasm_fs=arch/$machine/disasm.fs],)
+if test -f "$srcdir/arch/$machine/disasm.fs"; then
+  disasm_fs=arch/$machine/asm.fs
+fi
 AC_SUBST(disasm_fs)
 
 AC_PATH_PROG(INSTALL_INFO,install-info,[echo '>>>>Please make info dir entry:'],$PATH:/sbin:/usr/sbin:/usr/local/sbin)
```
Seems like they also did something like that here: https://git.savannah.gnu.org/cgit/gforth.git/tree/configure.ac#n864.

The error about gforth missing from the PATH may or may not be relevant.

Otherwise, this patch upon your work seems to get me further into the build:
```patch
+{ stdenv, lib, fetchurl, m4, buildPackages, gforth, autoreconfHook, automake, autoconf }:
 
 let
   version = "0.7.3";
@@ -12,7 +12,23 @@ stdenv.mkDerivation {
     sha256 = "1c1bahc9ypmca8rv2dijiqbangm1d9av286904yw48ph7ciz4qig";
   };
 
-  nativeBuildInputs = [ m4 ] ++ lib.optional crossCompiling gforth;
+  patches = [
+    # To enable cross-compilation
+    ./cross.patch
+  ];
+
+  postPatch = ''
+    rm configure
+    substituteInPlace configure.in \
+      --replace "arm*)" "aarch64*)" \
+      --replace "/sbin/ldconfig" "ldconfig"
+    autoupdate
+  '';
+
+  #strictDeps = true;
+
+  depsBuildBuild = [ automake m4 autoconf autoreconfHook ];
+  #nativeBuildInputs = [ m4 ] ++ lib.optionals crossCompiling [ gforth autoreconfHook ];
   configurePlatforms = [ "build" "host" ] ++ lib.optional (stdenv.targetPlatform != stdenv.hostPlatform) "target";
```
However, the more I'm looking into this, the more I think that this version of gforth might not really support aarch64. I'm not sure which arch you're targeting, but it might be worth trying to get the newer / bleeding edge version building. Of course, your applications need to support that as well.

Note that I tried to simply build the bleeding edge version, but that didn't work :/. So it might take some work to get that running too.

Build errors after applying above patches
```
gforth-aarch64-unknown-linux-gnu> aarch64-unknown-linux-gnu-gcc -c  -I./../arch/arm -I. -Wall -O2 -fomit-frame-pointer -DHAVE_CONFIG_H -DFORCE_LL -DFORCE_REG -DDEFAULTPATH='".:/nix/store/34syz28rk4bii2rq1ab7sgfxz4vx70ac-gforth-aarch64-unknown-linux-gnu-0.7.3/lib/gforth/site-forth:/nix/store/34syz28rk4bii2rq1ab7sgfxz4vx70ac-gforth-aarch64-unknown-linux-gnu-0.7.3/share/gforth/site-forth:/nix/store/34syz28rk4bii2rq1ab7sgfxz4vx70ac-gforth-aarch64-unknown-linux-gnu-0.7.3/lib/gforth/0.7.3:/nix/store/34syz28rk4bii2rq1ab7sgfxz4vx70ac-gforth-aarch64-unknown-linux-gnu-0.7.3/share/gforth/0.7.3"'   -o ../arch/arm/cacheflush-linux.o ../arch/arm/cacheflush-linux.c
gforth-aarch64-unknown-linux-gnu> /build/cczoNQlp.s: Assembler messages:
gforth-aarch64-unknown-linux-gnu> /build/cczoNQlp.s:15: Error: operand 1 must be an integer register -- `mov r0,x3'
gforth-aarch64-unknown-linux-gnu> /build/cczoNQlp.s:16: Error: operand 1 must be an integer register -- `mov r1,x4'
gforth-aarch64-unknown-linux-gnu> /build/cczoNQlp.s:17: Error: operand 1 must be an integer register -- `mov r2,#0'
gforth-aarch64-unknown-linux-gnu> /build/cczoNQlp.s:18: Error: unknown mnemonic `swi' -- `swi #0x9f0002'
gforth-aarch64-unknown-linux-gnu> make[3]: *** [Makefile:128: ../arch/arm/cacheflush-linux.o] Error 1
```
Will do a check on how far I get building the _native_ bleeding edge version.
