From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Tue, 27 Jun 2023 12:44:31 +0000
Message-ID: <181484.rc1243674823@nixpkgs.nixlore.dev>
In-Reply-To: <181484.rc960127474@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.rc960127474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r1243674823
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/mlflow/default.nix b/nixos/modules/services/development/mlflow/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +  flags = lib.concatStringsSep " " (lib.mapAttrsToList toFlags cfg.settings);
> +
> +  valueType = with lib.types;
> +    nullOr (oneOf [ bool float int package path port str ]);
> +
> +  settingsType = with lib.types;
> +    submodule {
> +      freeformType = attrsOf (oneOf [ valueType (listOf valueType) ]);

Oh, this is a bit of an experiment I guess. I was trying to come up with a generically usable flags type so you could specify flags as an attribute set. Most flags would take a single value, but I had to account for flags that might need to be specified repeatedly so I made it possible to use lists for that. The `nullOr` should probably be a layer higher so only one null can be specified. It's there to allow someone to override remove a flag with `mkForce null`.
