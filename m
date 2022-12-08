From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/garage: provide multiple versions to provide an upgrade path for future major releases
Date: Thu, 08 Dec 2022 21:50:36 +0000
Message-ID: <196195.rc1043858147@nixpkgs.nixlore.dev>
In-Reply-To: <196195.patch.1db2175e7ab2@nixpkgs.nixlore.dev>
References: <196195@nixpkgs.nixlore.dev> <196195.patch.1db2175e7ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196195#discussion_r1043858147
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -56,10 +59,12 @@ in
>      };
>  
>      package = mkOption {
> -      default = pkgs.garage;
> -      defaultText = literalExpression "pkgs.garage";
> +      # TODO: when 22.11 is released, put a stateVersion check on Garage 0.7.
> +      default = if versionOlder stateVersion "23.05" then pkgs.garage_0_8_0
> +                else pkgs.garage_0_7;

22.11 is released, is this a reoccurring TODO?

Is the default set correctly? Might have a look at the `services.postgresql.package` definition.
