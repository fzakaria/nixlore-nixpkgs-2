From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compsize: use upstream's installer
Date: Mon, 29 Mar 2021 05:14:49 +0000
Message-ID: <117438.rc603018227@nixpkgs.nixlore.dev>
In-Reply-To: <117438.rc600722775@nixpkgs.nixlore.dev>
References: <117438@nixpkgs.nixlore.dev> <117438.rc600722775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117438#discussion_r603018227
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/compsize/default.nix b/pkgs/os-specific/linux/compsize/default.nix
> @@ -13,18 +13,17 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ btrfs-progs ];
>  
> -  installPhase = ''
> -    mkdir -p $out/bin
> +  PREFIX = placeholder "out";
> +
> +  preInstall = ''
>      mkdir -p $out/share/man/man8

That's fair enough, however setting the variables your proposed way makes it a bash specific implementation detail which is not nice either. Passing it as an `installFlag` now instead.
