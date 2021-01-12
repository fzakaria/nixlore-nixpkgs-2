From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redshift: use config file instead of passing parameters, using RFC42
Date: Tue, 12 Jan 2021 21:05:19 +0000
Message-ID: <108739.rc556094119@nixpkgs.nixlore.dev>
In-Reply-To: <108739.rc556060316@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev> <108739.rc556060316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739#discussion_r556094119
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -88,51 +71,101 @@ in {
> [...]
> -    extraOptions = mkOption {
> -      type = types.listOf types.str;
> -      default = [];
> -      example = [ "-v" "-m randr" ];
> +    settings = mkOption {
> +      type = types.submodule {
> +        freeformType = settingsFormat.type;
> +      };

Also, I am quite sure that `redshift` actually checks for invalid inputs and gives an error in case of them being set. But let me try first and I will post the results later on.
