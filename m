From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 08 Jan 2021 01:19:50 +0000
Message-ID: <108739.rc553686425@nixpkgs.nixlore.dev>
In-Reply-To: <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.patch.8e5f670aa2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r553686425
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

Not adding `bool` here since the only bool option in documentation is `fade`, and it would need to be converted from `true`/`false` to `1`/`0`.
