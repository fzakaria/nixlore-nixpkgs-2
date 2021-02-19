From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xnu: update and restructure
Date: Fri, 19 Feb 2021 08:12:09 +0000
Message-ID: <110840.c781910739@nixpkgs.nixlore.dev>
In-Reply-To: <110840@nixpkgs.nixlore.dev>
References: <110840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110840#issuecomment-781910739
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I was able to get stdenv to build using [a highly sophisticated approach](https://i.imgur.com/5AnOxQl.gifv). Idk if any of this will actually be useful, but I guess I'll post it here anyway.

I think this patch fixes the first issue I was running into:
```diff
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
@@ -5,9 +5,9 @@ let
   # This could be found as /System/DriverKit/usr/local/libexec/availability.pl
   # TODO: update below output when new macOS SDK released.
   availability_pl = writeShellScript "availability.pl" ''
-    if [ "\$1" == "--macosx" ]; then
+    if [ "$1" == "--macosx" ]; then
       echo 10.0 10.1 10.2 10.3 10.4 10.5 10.6 10.7 10.8 10.9 10.10 10.10.2 10.10.3 10.11 10.11.2 10.11.3 10.11.4 10.12 10.12.1 10.12.2 10.12.4 10.13 10.13.1 10.13.2 10.13.4 10.14 10.14.1 10.14.4 10.14.5 10.14.6 10.15 10.15.1
-    elif [ "\$1" == "--ios" ]; then
+    elif [ "$1" == "--ios" ]; then
       echo 2.0 2.1 2.2 3.0 3.1 3.2 4.0 4.1 4.2 4.3 5.0 5.1 6.0 6.1 7.0 7.1 8.0 8.1 8.2 8.3 8.4 9.0 9.1 9.2 9.3 10.0 10.1 10.2 10.3 11.0 11.1 11.2 11.3 11.4 12.0 12.1 12.2 12.3 12.4 13.0 13.1 13.2 13.3 13.4 13.5 13.6
     fi
   '';
@@ -130,6 +130,13 @@ appleDerivation ({
     )
   '';
 
+  doInstallCheck = true;
+  # Sanity check. Make sure darwin availability macros work.
+  installCheckPhase = ''
+    echo 'checking darwin symbol aliases... '
+    grep __DARWIN_ALIAS_STARTING_MAC___MAC_10_6 $out/include/sys/_symbol_aliasing.h
+  '';
```
The extra backslashes broke the availability script, causing it to exit and output nothing. The return status was not checked so the build "succeeded" and produced an empty symbol aliasing header, causing seemingly unrelated failures later. So maybe a sanity check is warranted here.

After that, I run into this error later on when building bash:
```
 clang -L./builtins -L./lib/readline -L./lib/readline -L./lib/glob -L./lib/tilde  -L./lib/sh    -g -O2 -Wno-parentheses -Wno-format-security -o bash shell.o eval.o y.tab.o general.o make_cmd.o print_cmd.o  dispose_cmd.o execute_cmd.o variables.o copy_cmd.o error.o expr.o flags.o jobs.o subst.o hashcmd.o hashlib.o mailcheck.o trap.o input.o unwind_prot.o pathexp.o sig.o test.o version.o alias.o array.o arrayfunc.o assoc.o braces.o bracecomp.o bashhist.o bashline.o  list.o stringlib.o locale.o findcmd.o redir.o pcomplete.o pcomplib.o syntax.o xmalloc.o  -lbuiltins -lglob -lsh  -lhistory  -ltilde  lib/intl/libintl.a    -ldl
Undefined symbols for architecture x86_64:
  "___darwin_check_fd_set_overflow", referenced from:
      _input_avail in libsh.a(input_avail.o)
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:573: bash] Error 1
builder for '/nix/store/hvr310gj50rrw4mnlrxnipajpc8ajjm8-bash-4.4-p23.drv' failed with exit code 2
```
I don't know what `___darwin_check_fd_set_overflow` is but it's marked 10.16+ so I just patched it out of Libsystem, lol:
```diff

--- a/include/sys/_types/_fd_def.h
+++ b/include/sys/_types/_fd_def.h
@@ -51,55 +51,29 @@ typedef struct fd_set {
 	__int32_t       fds_bits[__DARWIN_howmany(__DARWIN_FD_SETSIZE, __DARWIN_NFDBITS)];
 } fd_set;
 
-int __darwin_check_fd_set_overflow(int, const void *, int) __API_AVAILABLE(macosx(10.16), ios(14.0), tvos(14.0), watchos(7.0));
 __END_DECLS
 
 __header_always_inline int
 __darwin_check_fd_set(int _a, const void *_b)
 {
-#ifdef __clang__
-#pragma clang diagnostic push
-#pragma clang diagnostic ignored "-Wunguarded-availability-new"
-#endif
-	if ((uintptr_t)&__darwin_check_fd_set_overflow != (uintptr_t) 0) {
-#if defined(_DARWIN_UNLIMITED_SELECT) || defined(_DARWIN_C_SOURCE)
-		return __darwin_check_fd_set_overflow(_a, _b, 1);
-#else
-		return __darwin_check_fd_set_overflow(_a, _b, 0);
-#endif
-	} else {
-		return 1;
-	}
-#ifdef __clang__
-#pragma clang diagnostic pop
-#endif
+    return 1;
 }
 
 /* This inline avoids argument side-effect issues with FD_ISSET() */
 __header_always_inline int
 __darwin_fd_isset(int _fd, const struct fd_set *_p)
 {
-	if (__darwin_check_fd_set(_fd, (const void *) _p)) {
-		return _p->fds_bits[(unsigned long)_fd / __DARWIN_NFDBITS] & ((__int32_t)(((unsigned long)1) << ((unsigned long)_fd % __DARWIN_NFDBITS)));
-	}
-
 	return 0;
 }
 
 __header_always_inline void
 __darwin_fd_set(int _fd, struct fd_set *const _p)
 {
-	if (__darwin_check_fd_set(_fd, (const void *) _p)) {
-		(_p->fds_bits[(unsigned long)_fd / __DARWIN_NFDBITS] |= ((__int32_t)(((unsigned long)1) << ((unsigned long)_fd % __DARWIN_NFDBITS))));
-	}
 }
 
 __header_always_inline void
 __darwin_fd_clr(int _fd, struct fd_set *const _p)
 {
-	if (__darwin_check_fd_set(_fd, (const void *) _p)) {
-		(_p->fds_bits[(unsigned long)_fd / __DARWIN_NFDBITS] &= ~((__int32_t)(((unsigned long)1) << ((unsigned long)_fd % __DARWIN_NFDBITS))));
-	}
 }
```
Later on I ran into issues with `__SPI_AVAILABLE`, which doesn't seem to be applicable for macOS, so I defined it to nothing:
```diff
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
@@ -68,6 +69,11 @@ appleDerivation {
       #define API_UNAVAILABLE(...)
 
     #endif
+
+    #if !defined(__SPI_AVAILABLE)
+      #define __SPI_AVAILABLE(...)
+    #endif
```
The next issue was `error: use of undeclared identifier 'strcasecmp'` during LLVM 7 compilation. Turns out there are multiple headers named `strings.h` in the apple sources and Libsystem is using the wrong one (internal strings.h from xnu, rather than the one we want from Libc).
```diff
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
@@ -30,7 +31,6 @@ appleDerivation {
         gethostuuid.h
         libproc.h
         spawn.h
-        strings.h
       ")
     )
```
