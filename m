From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: include fortify-headers before libc includes for musl
Date: Mon, 06 Mar 2023 07:34:15 +0000
Message-ID: <219421.rc1126034150@nixpkgs.nixlore.dev>
In-Reply-To: <219421.rc1125703368@nixpkgs.nixlore.dev>
References: <219421@nixpkgs.nixlore.dev> <219421.rc1125703368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219421#discussion_r1126034150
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

Ah, these cross compilers! I think they are genuinely broken in this regard. The full include list is:
```
$ nix build -L --impure --expr 'with import ./. {}; pkgsStatic.stdenv.mkDerivation { name = "probe"; buildCommand = "echo | $CXX -x c++ -E -v - |& fgrep -B10 search; exit 1"; }' |& unnix

#include "..." search starts here:
#include <...> search starts here:
 /<<NIX>>/x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../x86_64-unknown-linux-musl/include/c++/13.0.1
 /<<NIX>>/x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../x86_64-unknown-linux-musl/include/c++/13.0.1/x86_64-unknown-linux-musl
 /<<NIX>>/x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../x86_64-unknown-linux-musl/include/c++/13.0.1/backward
 /<<NIX>>/x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../x86_64-unknown-linux-musl/sys-include
 /<<NIX>>/x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/../../../../x86_64-unknown-linux-musl/include
 /<<NIX>>/x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/include
 /<<NIX>>/musl-static-x86_64-unknown-linux-musl-1.2.3-dev/include
 /<<NIX>>/x86_64-unknown-linux-musl-stage-final-gcc-13.0.0/lib/gcc/x86_64-unknown-linux-musl/13.0.1/include-fixed
probe-x86_64-unknown-linux-musl> End of search list.
```
Here `sys-include` completely shadows `/<<NIX>>/musl-static-x86_64-unknown-linux-musl-1.2.3-dev/include` injected later. I think it's a major problem as we effectively can't replace libc. I'll try to send a PR against `gcc` that removes it.
