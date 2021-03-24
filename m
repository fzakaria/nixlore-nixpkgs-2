From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compsize: use upstream's installer
Date: Wed, 24 Mar 2021 17:50:03 +0000
Message-ID: <117438.rc600722775@nixpkgs.nixlore.dev>
In-Reply-To: <117438.patch.d32901c0fcc7@nixpkgs.nixlore.dev>
References: <117438@nixpkgs.nixlore.dev> <117438.patch.d32901c0fcc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117438#discussion_r600722775
X-GitHub-Login: SuperSandro2000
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

```suggestion
  preInstall = ''
    mkdir -p $out/share/man/man8
    export PREFIX="${placeholder "out"}";
```
