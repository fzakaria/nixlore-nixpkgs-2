From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc's include order differs between glibc and musl
Date: Sat, 18 Jun 2022 21:30:08 +0000
Message-ID: <142066.c1159568114@nixpkgs.nixlore.dev>
In-Reply-To: <142066@nixpkgs.nixlore.dev>
References: <142066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142066#issuecomment-1159568114
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following hack we can reorder includes slightly:
```diff
--- a/gcc/config/linux.h
+++ b/gcc/config/linux.h
@@ -192,12 +192,12 @@ see the files COPYING3 and COPYING.RUNTIME respectively.  If not, see
 #define INCLUDE_DEFAULTS                               \
   {                                                    \
     INCLUDE_DEFAULTS_MUSL_GPP                          \
+    { GCC_INCLUDE_DIR, "GCC", 0, 1, 0, 0 },            \
     INCLUDE_DEFAULTS_MUSL_LOCAL                                \
     INCLUDE_DEFAULTS_MUSL_PREFIX                       \
     INCLUDE_DEFAULTS_MUSL_CROSS                                \
     INCLUDE_DEFAULTS_MUSL_TOOL                         \
     INCLUDE_DEFAULTS_MUSL_NATIVE                       \
-    { GCC_INCLUDE_DIR, "GCC", 0, 1, 0, 0 },            \
     { 0, 0, 0, 0, 0, 0 }                               \
   }
 #endif
```
```
$ nix-shell . --pure -A pkgsMusl.bison --run 'gcc -v -x c -E - </dev/null' |& unnix
...
 /<<NIX>>/gcc-11.3.0/lib/gcc/x86_64-unknown-linux-musl/11.3.0/include
 /<<NIX>>/gcc-11.3.0/include
 /<<NIX>>/musl-1.2.3-dev/include
 /<<NIX>>/gcc-11.3.0/lib/gcc/x86_64-unknown-linux-musl/11.3.0/include-fixed
...
```
It's still deviating from what we have on `glibc`, but I think it's a step in right direction. I'll spend some time to understand which define affects which header and will propose it upstream,
