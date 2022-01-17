From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hlint: add manpage
Date: Mon, 17 Jan 2022 18:43:39 +0000
Message-ID: <155382.rc786235753@nixpkgs.nixlore.dev>
In-Reply-To: <155382.r854710263@nixpkgs.nixlore.dev>
References: <155382@nixpkgs.nixlore.dev> <155382.r854710263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155382#discussion_r786235753
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -88,6 +88,13 @@ self: super: {
> [...]
>    }) super.git-annex;
>  
> +  hlint = super.hlint.overrideAttrs(oa: {
> +    postInstall = ''
> +      mkdir -p $out/share/man
> +      cp data/hlint.1 $out/share/man
> +      '';
> +  });

* `overrideCabal` makes sure modifications are not later rolled back by another chained haskell override (we want to override the args to `haskellPackages.mkDerivation`, not `stdenv.mkDerivation`).
* `drv` is used  generally as “old args” variable in the `configuration*` files, so stick with that.
* Make sure to concatenate the `postInstall` with the old one (if any).

```suggestion
  hlint = overrideCabal (drv: {
    postInstall = ''
      mkdir -p $out/share/man
      cp data/hlint.1 $out/share/man
    '' + drv.postInstall or "";
  }) super.hlint;
```
