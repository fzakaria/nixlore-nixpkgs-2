From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sat, 29 May 2021 02:57:31 +0000
Message-ID: <124055.rc641879848@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc639510467@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc639510467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641879848
X-GitHub-Login: happysalada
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

in the migrations, there is probably a "create extention". You need to be superuser to do those.
(I ran into the same problem with another app using postgis for example)
You can probably get away without needing superuser priviledge if you ensure that the extension is there.
