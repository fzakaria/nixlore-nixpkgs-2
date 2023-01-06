From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Fri, 06 Jan 2023 06:58:52 +0000
Message-ID: <209063.c1373215296@nixpkgs.nixlore.dev>
In-Reply-To: <209063@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#issuecomment-1373215296
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that `--sysroot=...` hack is too late in cc flags: it clobbers wasi `--sysroot=/`. testing the following locally:

```diff
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -335,13 +335,15 @@ stdenv.mkDerivation {
     # We use --sysroot=/nix/store/does/not/exist to drop embedded default
     # path to glibc headers gcc was built against. Without it -idirafter
     # only appends to the list and outdated glibc headers end up being
-    # used.
+    # used. 'cc-cflags-before' is used to allow user's --sysroot= option
+    # to override our default.
     + optionalString (libc != null) (''
       touch "$out/nix-support/libc-cflags"
       touch "$out/nix-support/libc-ldflags"
       echo "-B${libc_lib}${libc.libdir or "/lib/"}" >> $out/nix-support/libc-crt1-cflags
     '' + optionalString (!(cc.langD or false)) ''
-      echo "--sysroot=/nix/store/does/not/exist -idirafter ${libc_dev}${libc.incdir or "/include"}" >> $out/nix-support/libc-cflags
+      echo "--sysroot=/nix/store/does/not/exist" >> $out/nix-support/cc-cflags-before
+      echo "-idirafter ${libc_dev}${libc.incdir or "/include"}" >> $out/nix-support/libc-cflags
     '' + optionalString (isGNU && (!(cc.langD or false))) ''
       for dir in "${cc}"/lib/gcc/*/*/include-fixed; do
         echo '-idirafter' ''${dir} >> $out/nix-support/libc-cflags
```

Will update the branch once confirm it fixes `firefox` for me. Will be another world rebuild unfortunately.
