From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 03:45:57 +0000
Message-ID: <108625.rc553093239@nixpkgs.nixlore.dev>
In-Reply-To: <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev> <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#discussion_r553093239
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -91,13 +121,27 @@ in {
>        '';
>      };
>  
> -    extraOptions = mkOption {
> -      type = types.listOf types.str;
> -      default = [];
> -      example = [ "-v" "-m randr" ];
> +    extraConfig = mkOption {

Renamed because this is technically not an option anymore, and `extraConfig` seems to be the more standard name for this.
