From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Fri, 13 May 2022 12:46:47 +0000
Message-ID: <117126.rc872361328@nixpkgs.nixlore.dev>
In-Reply-To: <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev> <117126.patch.8e14bf10c2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#discussion_r872361328
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -477,17 +497,31 @@ in {
> [...]
> +
> +        export PGPASSFILE
> +        PGPASSFILE=$(mktemp)
> +        cat > $PGPASSFILE <<EOF
> +        ${cfg.database.host}:${toString cfg.database.port}:${cfg.database.name}:${cfg.database.user}:$(cat ${cfg.database.passwordFile})
> +        EOF
> +
> +        if [ $(psql --host ${cfg.database.host} --user ${cfg.database.user} ${cfg.database.name} -c \

I think `--host` and `--user` should be set via the PGHOST and PGUSER environment variables, which should be defined in `systemd.services.mastodon-init-db.environment`. That way we don't have to generate that much bash code in Nix.
