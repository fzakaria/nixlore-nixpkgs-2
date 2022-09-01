From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Thu, 01 Sep 2022 00:40:04 +0000
Message-ID: <181484.rc960127474@nixpkgs.nixlore.dev>
In-Reply-To: <181484.patch.58364e8d7e0b@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.patch.58364e8d7e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r960127474
X-GitHub-Login: RaitoBezarius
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

It is a complicated type that do allows `[ null null null ]` alas, wonder if it could be simpler even if you do accept more broken types and let runtime do its work, but no strong feeling.
