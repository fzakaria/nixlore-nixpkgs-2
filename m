From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: fix cross-compilation
Date: Fri, 28 Jul 2023 01:53:33 +0000
Message-ID: <245793.rc1276998701@nixpkgs.nixlore.dev>
In-Reply-To: <245793.patch.cf25fdfac063@nixpkgs.nixlore.dev>
References: <245793@nixpkgs.nixlore.dev> <245793.patch.cf25fdfac063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245793#discussion_r1276998701
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fio/default.nix b/pkgs/tools/system/fio/default.nix
> @@ -16,6 +16,13 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optional (!stdenv.isDarwin) libaio;
>  
> +  # ./configure does not support autoconf-style --build=/--host=.
> +  # We use CROSS_COMPILE= instead.
> +  configurePlatforms = [ ];
> +
> +  makeFLags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +    "CROSS_COMPILE=${stdenv.hostPlatform.config}-"

Why not
```suggestion
    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
```
which we may set unconditionally.
