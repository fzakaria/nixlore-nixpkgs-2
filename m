From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/keycloak: Init
Date: Tue, 20 Oct 2020 18:14:40 +0000
Message-ID: <99906.rc508738856@nixpkgs.nixlore.dev>
In-Reply-To: <99906.rc500942125@nixpkgs.nixlore.dev>
References: <99906@nixpkgs.nixlore.dev> <99906.rc500942125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99906#discussion_r508738856
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -0,0 +1,441 @@
> [...]
> +            $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='${cfg.databaseUsername}'" | grep -q 1 || $PSQL -tAc "CREATE ROLE ${cfg.databaseUsername} WITH LOGIN PASSWORD '$db_password' CREATEDB"
> +
> +            $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = 'keycloak'" | grep -q 1 || $PSQL -tAc 'CREATE DATABASE "keycloak" OWNER "${cfg.databaseUsername}"'
> +            current_owner=$($PSQL -tAc "SELECT pg_catalog.pg_get_userbyid(datdba) FROM pg_catalog.pg_database WHERE datname = 'keycloak'")
> +            if [[ "$current_owner" != "${cfg.databaseUsername}" ]]; then
> +                $PSQL -tAc 'ALTER DATABASE "keycloak" OWNER TO "${cfg.databaseUsername}"'
> +                if [[ -e "${config.services.postgresql.dataDir}/.reassigning_keycloak" ]]; then
> +                    echo "Reassigning ownership of database keycloak to user ${cfg.databaseUsername} failed on last boot. Failing..." >&2

I've removed this this and now force the local db username to be `keycloak` - I figure there isn't really a need for it to be configurable when a local db is provisioned automatically.
