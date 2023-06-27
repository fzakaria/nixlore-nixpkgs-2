From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Tue, 27 Jun 2023 12:40:02 +0000
Message-ID: <181484.rc1243668701@nixpkgs.nixlore.dev>
In-Reply-To: <181484.rc960129785@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.rc960129785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r1243668701
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/mlflow/default.nix b/nixos/modules/services/development/mlflow/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +      lib.concatMapStringsSep " " (x: toFlags k x) v
> +    else
> +      "${keyToFlag k} ${toString v}";
> +
> +  flags = lib.concatStringsSep " " (lib.mapAttrsToList toFlags cfg.settings);
> +
> +  valueType = with lib.types;
> +    nullOr (oneOf [ bool float int package path port str ]);

I guess this might be covered by path already so maybe it's not necessary. I was just thinking of anything you might want to pass to a flag.
