From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: include fortify-headers before libc includes for musl
Date: Sun, 05 Mar 2023 22:13:50 +0000
Message-ID: <219421.rc1125743797@nixpkgs.nixlore.dev>
In-Reply-To: <219421.rc1125703368@nixpkgs.nixlore.dev>
References: <219421@nixpkgs.nixlore.dev> <219421.rc1125703368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219421#discussion_r1125743797
X-GitHub-Login: risicle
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

I did of course start out using `-idirafter`, but for me at least, building `pkgsStatic.tests.hardeningFlags.fortify1ExplicitEnabledExecTest` from #217390 (with gcc'c `-v` flag hacked in to its `writeCBinWithStdenv`) gives me:
```
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/???-x86_64-unknown-linux-musl-stage-final-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-musl/12.2.0/../../../../x86_64-unknown-linux-musl/sys-include
 /nix/store/???-x86_64-unknown-linux-musl-stage-final-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-musl/12.2.0/../../../../x86_64-unknown-linux-musl/include
 /nix/store/???-x86_64-unknown-linux-musl-stage-final-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-musl/12.2.0/include
 /nix/store/???-musl-static-x86_64-unknown-linux-musl-1.2.3-dev/include
 /nix/store/???-x86_64-unknown-linux-musl-stage-final-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-musl/12.2.0/include-fixed
End of search list.
```
with gcc's `sys-include` dir having all the c standard headers, so this didn't work.
