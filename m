From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/keycloak: Init
Date: Wed, 07 Oct 2020 17:10:17 +0000
Message-ID: <99906.rc501175844@nixpkgs.nixlore.dev>
In-Reply-To: <99906.rc500936056@nixpkgs.nixlore.dev>
References: <99906@nixpkgs.nixlore.dev> <99906.rc500936056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99906#discussion_r501175844
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,441 @@
> [...]
> +                  echo "Database password file ${cfg.databasePasswordFile} not found! Aborting." >&2
> +                  exit 1
> +              fi
> +              cp ${keycloakConfig} /var/lib/keycloak/configuration/standalone.xml
> +              db_password="$(<'${cfg.databasePasswordFile}')"
> +              ${pkgs.replace}/bin/replace-literal -fe '@db-password@' "$db_password" /var/lib/keycloak/configuration/standalone.xml
> +
> +              mkdir -p /var/lib/keycloak/{deployments,ssl}

I rewrote this; it now uses `RuntimeDirectory` for all required directories.
