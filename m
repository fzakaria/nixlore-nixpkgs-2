From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: add database.* options
Date: Thu, 01 Apr 2021 20:56:55 +0000
Message-ID: <108906.rc605941727@nixpkgs.nixlore.dev>
In-Reply-To: <108906.patch.0a8c558e203a@nixpkgs.nixlore.dev>
References: <108906@nixpkgs.nixlore.dev> <108906.patch.0a8c558e203a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108906#discussion_r605941727
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -20,10 +15,10 @@ let
> [...]
>        [ "$(${pgbin}/psql -Atc "select 1 from pg_database where datname='$1'")" == "1" ]
>      }
> -    if ! db_exists "${dbName}"; then
> -      ${pgbin}/psql postgres -c "CREATE ROLE ${dbUser} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${dbPassword}'"
> -      ${pgbin}/createdb --owner "${dbUser}" "${dbName}"
> -      ${pgbin}/psql "${dbName}" -c "CREATE EXTENSION IF NOT EXISTS hstore"
> +    if ! db_exists "${cfg.database.name}"; then
> +      ${pgbin}/psql postgres -c "CREATE ROLE \"${cfg.database.user}\" WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${cfg.database.password}'"

Is this the database escaping you added? In my experience, what causes escaping bugs in the connection string is the password because it might have special characters. Not the username.
