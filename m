From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: include fortify-headers before libc includes for musl
Date: Mon, 06 Mar 2023 22:38:31 +0000
Message-ID: <219421.rc1127114355@nixpkgs.nixlore.dev>
In-Reply-To: <219421.rc1125703368@nixpkgs.nixlore.dev>
References: <219421@nixpkgs.nixlore.dev> <219421.rc1125703368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219421#discussion_r1127114355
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

`ignoring duplicate directory "/nix/store/pd1dj9hbndmhndv34yffnr3m7dy4503p-musl-1.2.3-dev/include"` might be a hint.

I suspect it comes from default `gcc`'s embedded path set by `--with-native-system-header-dir=`. I've been meaning to remove that from default search paths as well, but did not come up yet with a clean way to do it yet :(
