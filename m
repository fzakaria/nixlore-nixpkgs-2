From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Tue, 27 Jun 2023 12:24:34 +0000
Message-ID: <181484.rc1243647697@nixpkgs.nixlore.dev>
In-Reply-To: <181484.rc954953836@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.rc954953836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r1243647697
X-GitHub-Login: Lucus16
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

As far as I remember the service will fail to start and a sysadmin can manually run the migration or downgrade mlflow or whatever. If we coupled the schema version to the `stateVersion`, we'd need to support many versions of mlflow. For postgres, that's easy because it's popular but mlflow isn't that popular so I think it's better to keep it simple?
