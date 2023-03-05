From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: include fortify-headers before libc includes for musl
Date: Sun, 05 Mar 2023 19:42:59 +0000
Message-ID: <219421.rc1125722473@nixpkgs.nixlore.dev>
In-Reply-To: <219421.rc1125703368@nixpkgs.nixlore.dev>
References: <219421@nixpkgs.nixlore.dev> <219421.rc1125703368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219421#discussion_r1125722473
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

The block comment a little bit above explains it better. Basically, the uses of `-idirafter` here are trying to supply a set of headers which will be referred to _after_ libc's, but we need to inject `fortify-headers` _before_ libc's.

Though it's a good point I shouldn't put my block between the `-B` addition and the `-idirafter` addition it necessitates.
