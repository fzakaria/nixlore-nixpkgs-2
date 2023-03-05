From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: include fortify-headers before libc includes for musl
Date: Sun, 05 Mar 2023 20:47:58 +0000
Message-ID: <219421.rc1125732052@nixpkgs.nixlore.dev>
In-Reply-To: <219421.rc1125703368@nixpkgs.nixlore.dev>
References: <219421@nixpkgs.nixlore.dev> <219421.rc1125703368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219421#discussion_r1125732052
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -347,6 +355,8 @@ stdenv.mkDerivation {
>        touch "$out/nix-support/libc-cflags"
>        touch "$out/nix-support/libc-ldflags"
>        echo "-B${libc_lib}${libc.libdir or "/lib/"}" >> $out/nix-support/libc-crt1-cflags
> +    '' + optionalString includeFortifyHeaders' ''
> +      echo "-isystem ${fortify-headers}/include" >> $out/nix-support/libc-cflags

I'm not sure this comment is accurate WRT `-B` handling (AFAIU `-B` only redirects lookup of `.o` and executable tools search). `-B` should not affect include search.

It also does not touch on `-idirafter` vs `-isystem` (or I fail to read it as such). My understanding is that if you want two paths for libc headers you just use two identical options: `-I pre -I post`, or `-idirafter pre -idirafter post`. At least you get them sequentially. If you are using `-isystem pre -idirafter post` you get a gap between them where other stuff can get in (apart from special duplicates `-I` handling).

I think `-isystem` inserts headers before `gcc`'s default headers. `-idirafter` inserts after default `gcc`'s headers. I would say the canonical order is:
1. user's `-I`
2. `gcc`'s own includes
3. libc includes

`nixpkgs` usually abuses `-isystem` to insert c++ headers lookup path early (earlier than `gcc`'s own "fixed" or wrapping headers around libc, only then libc goes). You probably wan to insert `fortify-headers` after [2.], not after [1.] as it will override `gcc`'s headers.

The annoyance though is that `musl` does not match `glibc` in this picture and slightly messes up "`gcc`'s own includes" step and makes headers order even more confusing: https://github.com/NixOS/nixpkgs/issues/142066

Thus maybe it's a bit easier to reason about in a concrete change (intended versus actual). This is the search path before your change:
```
$ nix build -L --impure --expr 'with import ./. {}; pkgsMusl.stdenv.mkDerivation { name = "probe"; buildCommand = "echo | g++ -x c++ -E -v - |& fgrep -B10 search; exit 1"; }' |& unnix

probe> #include "..." search starts here:
probe> #include <...> search starts here:
probe>  /<<NIX>>/gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../include/c++/13.0.1
probe>  /<<NIX>>/gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../include/c++/13.0.1/x86_64-unknown-linux-musl
probe>  /<<NIX>>/gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../include/c++/13.0.1/backward
probe>  /<<NIX>>/gcc-13.0.0/include
probe>  /<<NIX>>/musl-1.2.3-dev/include
probe>  /<<NIX>>/gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/include
probe>  /<<NIX>>/gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/include-fixed
```
This is the search after your change:
```
$ nix build -L --impure --expr 'with import ./. {}; pkgsMusl.stdenv.mkDerivation { name = "probe"; buildCommand = "echo | g++ -x c++ -E -v - |& fgrep -B10 search; exit 1"; }' |& unnix

probe>  /<<NIX>>/fortify-headers-1.1alpine1/include
probe>  /<<NIX>>/gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../include/c++/13.0.1
probe>  /<<NIX>>/gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../include/c++/13.0.1/x86_64-unknown-linux-musl
probe>  /<<NIX>>/gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../include/c++/13.0.1/backward
probe>  /<<NIX>>/gcc-13.0.0/include
probe>  /<<NIX>>/musl-1.2.3-dev/include
probe>  /<<NIX>>/gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/include
probe>  /<<NIX>>/gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/include-fixed
```
Note the distance between `fortify-headers` and `musl-1.2.3-dev/include`. I would say ideally they should go in order one right after another.
