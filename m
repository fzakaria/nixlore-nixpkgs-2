From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Sat, 25 Sep 2021 02:00:56 +0000
Message-ID: <139174.rc715974415@nixpkgs.nixlore.dev>
In-Reply-To: <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev> <139174.patch.39757fe7cc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#discussion_r715974415
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -0,0 +1,142 @@
> [...]
> +      serviceConfig.Type = "oneshot";
> +      unitConfig.ConditionPathExists = "!/var/lib/lemmy/.db-setup";
> +      script = ''
> +        mkdir -p /var/lib/lemmy/
> +        PSQL() {
> +          /run/wrappers/bin/sudo -Hu postgres ${config.services.postgresql.package}/bin/psql --port=5432 "$@"
> +        }
> +        PSQL -tAc "CREATE ROLE lemmy WITH LOGIN;"

I'm just adding this as a comment so we don't forget, but we should not leave the user and database name hardcoded but take those from the config.
