From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-annex: wrap with lsof
Date: Mon, 18 Jul 2022 18:05:23 +0000
Message-ID: <181966.rc923675067@nixpkgs.nixlore.dev>
In-Reply-To: <181966.patch.7e9e6145e68f@nixpkgs.nixlore.dev>
References: <181966@nixpkgs.nixlore.dev> <181966.patch.7e9e6145e68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181966#discussion_r923675067
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -535,21 +535,20 @@ self: super: builtins.intersectAttrs super {
>        })
>        (addBuildTools (with pkgs.buildPackages; [makeWrapper python3Packages.sphinx]) super.futhark);
>  
> -  git-annex = let
> -    pathForDarwin = pkgs.lib.makeBinPath [ pkgs.coreutils ];
> -  in overrideCabal (drv: pkgs.lib.optionalAttrs (!pkgs.stdenv.isLinux) {
> +  git-annex = overrideCabal (drv: pkgs.lib.optionalAttrs (!pkgs.stdenv.isLinux) {

Your intention is to apply this everywhere, right?

```suggestion
  git-annex = overrideCabal (drv: {
```
