From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 08 Jan 2021 03:14:38 +0000
Message-ID: <108739.rc553717844@nixpkgs.nixlore.dev>
In-Reply-To: <108739.rc553686425@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.rc553686425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r553717844
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -91,48 +63,77 @@ in {
> [...]
>  
> -    extraOptions = mkOption {
> -      type = types.listOf types.str;
> -      default = [];
> -      example = [ "-v" "-m randr" ];
> +    settings = mkOption {
> +      type = types.submodule {
> +        freeformType = with types; (attrsOf (attrsOf (oneOf [str int float])));

BTW, the reason I decided to overwrite the types is to avoid some typos in the config, like the mentioned `fade` case already or someone trying to pass something as `null` to remove a default config (AFAIK this will not happen unless I explicitly write code to do so). And `redshift` doesn't have a release for almost 3 years already, so I think they breaking their config now is really unlikely.

But I think it is fair enough to use the more generic types too.
