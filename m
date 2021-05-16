From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 23:04:47 +0000
Message-ID: <123053.rc633151505@nixpkgs.nixlore.dev>
In-Reply-To: <123053.patch.033cdffa9ba0@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.patch.033cdffa9ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633151505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/atop/default.nix b/pkgs/os-specific/linux/atop/default.nix
> @@ -9,31 +19,55 @@ stdenv.mkDerivation rec {
> [...]
>    preInstall = ''
> -    mkdir -p "$out"/{bin,sbin}
> +    mkdir -p $out/bin
>    '';
> +  postInstall = ''
> +    # remove extra files we don't need
> +    rm -rf $out/{var,etc}
> +    rm -rf $out/bin/atop{sar,}-${version}

```suggestion
    rm -r $out/{var,etc} $out/bin/atop{sar,}-${version}
```
