From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Thu, 01 Sep 2022 00:49:45 +0000
Message-ID: <181484.rc960130800@nixpkgs.nixlore.dev>
In-Reply-To: <181484.rc954953836@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.rc954953836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r960130800
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/mlflow/default.nix b/nixos/modules/services/development/mlflow/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      '';
> +    };
> +
> +    autoUpgrade = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Automatically upgrade the mlflow backend store to new schema versions.

Wouldn't it be better to follow the `stateVersion` mechanism here? I do not know how much `mlflow` will have many major versions, but following NextCloud / PGSQL ways, we could pin the version and let the user do an explicit unpinning.
Otherwise, what would happen if we run mlflow v(N + 1) on a database having data for version N without upgrading, does the service fails to start?
