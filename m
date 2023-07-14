From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.6 -> 2.4.7
Date: Fri, 14 Jul 2023 07:21:57 +0000
Message-ID: <167071.c1635414905@nixpkgs.nixlore.dev>
In-Reply-To: <167071@nixpkgs.nixlore.dev>
References: <167071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167071#issuecomment-1635414905
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [when cross-compiling]
> 
> > is present in branches before [6becbd3](https://github.com/NixOS/nixpkgs/commit/6becbd39707fbf8306b35af1828893eec0d03646) When `help2man` call is still present we call `libtoolize` with wrong `bash` interpreter: `host` one instead of `build`
> 
> It's very suspicious that I never encountered this. My laptop and routers are now 100% cross-compiled, and have been at-least-mostly-cross-compiled for quite some time. Since the code in question is over six months old, and not part of the current release, I'll just take your word for it.

It required broken binfmt_misc interpreter to expose the bug. No need to take my word for it. We can observe the fact that `libtoool` relied on running foreign binaries by bringing `hepl2man` dependency back and faking an unhandled error from `libtoolize.in` against `master`:

```diff
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -2,4 +2,5 @@
 , runtimeShell
 , file
+, help2man
 }:

@@ -33,4 +34,13 @@ stdenv.mkDerivation rec {
     # avoid help2man run after 'libtoolize.in' update
     touch doc/libtoolize.1
+  '' + lib.optionalString stdenv.targetPlatform.isRiscV ''
+    # force help2man run to expose wrong call of libtoolize with
+    # unsupported "host" interpreter.
+
+    # make sure we don't report "No such file or directory" but expose
+    # "broken interpreter". We should not run interpreters anyway.
+    sed -i 'exit 42' libtoolize.in
+    sed -i 'i1 echo "UNSUPPORTED #!${runtimeShell}" interpreter"' libtoolize.in
+    rm doc/libtoolize.1
   '';

@@ -39,5 +49,5 @@ stdenv.mkDerivation rec {
   # add autoconf and automake or help2man dependencies here. That way we can
   # avoid pulling in perl and get away with just an `m4` depend.
-  nativeBuildInputs = [ m4 file ];
+  nativeBuildInputs = [ m4 file ] ++ lib.optionals stdenv.targetPlatform.isRiscV [ help2man ];
   propagatedBuildInputs = [ m4 file ];

```

This fails as:

```
$ nix build --no-link -f. pkgsCross.riscv64.libtool -L
...
libtool-riscv64-unknown-linux-gnu>   GEN      doc/libtoolize.1
libtool-riscv64-unknown-linux-gnu> help2man: can't get `--help' info from libtoolize
libtool-riscv64-unknown-linux-gnu> Try `--no-discard-stderr' if option outputs to stderr
```
> > If there is no immediate reason to patch `libtoolize`
> 
> There is: it's explained in the comment above in the code that does the patching. There's a reference to the `libtool` commit that made it necessary.
> 
> > it might be worth tweaking shebang mangling
> 
> Write a PR -- it might look easier than it really is, and that's the only way to find out.

I'll have to decline. Past experience with certain packages shows that there is no agreement on the final solution (usually after hours sunk into preparing and testing the fix). I'll leave the exercise to others.
