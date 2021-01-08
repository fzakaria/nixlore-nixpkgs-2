From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Fri, 08 Jan 2021 03:12:12 +0000
Message-ID: <108739.rc553717282@nixpkgs.nixlore.dev>
In-Reply-To: <108739.rc553686425@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.rc553686425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r553717282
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

@Infinisil So I remove the `type` here or change it to `type = types.submodule { freeFormType = settingsFormat.types; }` like I saw in RFC42 :thinking: ?

Asking because I am already using `settingsFormat.generate` (I may be using it wrong though): https://github.com/NixOS/nixpkgs/pull/108739/files#diff-61e7d28082c9dd1fe9bd0282f55b1cd33f1397fa87b424b6fdf71253e591bc02R122
