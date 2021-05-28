From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Fri, 28 May 2021 22:39:09 +0000
Message-ID: <124055.rc641843879@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc639510467@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc639510467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641843879
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +              mkdir -p /var/lib/plausible/
> +              PSQL() {
> +                /run/wrappers/bin/sudo -Hu postgres ${config.services.postgresql.package}/bin/psql --port=5432 "$@"
> +              }
> +              PSQL -tAc "CREATE EXTENSION IF NOT EXISTS citext;"
> +              PSQL -tAc "CREATE ROLE plausible WITH LOGIN;"
> +              PSQL -tAc "CREATE DATABASE plausible WITH OWNER plausible;"
> +              PSQL -tAc "ALTER USER plausible WITH SUPERUSER;"

Hmm weird, it's an "insufficient privilege" because of a missing right to create a database. I guess I gotta find out why it still wants to create it :/ 
EDIT: seems to be somewhat related to https://github.com/elixir-ecto/ecto_sql/commit/051baf669ef6ec92639ccc8b113d00b98047e927.
