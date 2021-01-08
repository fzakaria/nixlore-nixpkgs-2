From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 08 Jan 2021 02:54:09 +0000
Message-ID: <108739.rc553712807@nixpkgs.nixlore.dev>
In-Reply-To: <108739.rc553686425@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.rc553686425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r553712807
X-GitHub-Login: infinisil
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

One of the main reasons these formats have been abstracted into `pkgs.formats` is that you won't have to encode the type of them yourself. INI supports booleans, integers and nulls, but there's no need to worry about that since all the valid types and their string generation is handled by the `generator` function, which matches what its `type` can represent. So I suggest just using `settingsFormat.generate` here. This way the module can be reused for future redshift versions, even if that newly uses booleans and nulls in its config.

Note however that redshift uses integers 0/1 to encode `fade`, not booleans. So even though the Nix `type` does allow booleans you'll still have to use 0/1 to encode `fade`.
