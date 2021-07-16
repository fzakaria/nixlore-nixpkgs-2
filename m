From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plausible: Fix shell scripting errors, runtime fixes
Date: Fri, 16 Jul 2021 02:21:37 +0000
Message-ID: <130062.rc670919608@nixpkgs.nixlore.dev>
In-Reply-To: <130062.rc669546795@nixpkgs.nixlore.dev>
References: <130062@nixpkgs.nixlore.dev> <130062.rc669546795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130062#discussion_r670919608
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -26,12 +26,15 @@ let
> [...]
>  
>      # We need ecto 3.6 as this version checks whether the database exists before
>      # trying to create it. The creation attempt would always require super-user privileges
>      # and since 3.6 this isn't the case anymore.
> -    patches = [ ./ecto_sql-fix.patch ];
> +    patches = [
> +      ./ecto_sql-fix.patch
> +      ./plausible-Bump-clickhouse_ecto-dependency-to-be-compatible-with-ecto-3.6.patch

An additional info regarding this. Upstream provides now a secure way to read secrets, you can now specify a configuration folder and the which file the secret should be read from.
Appart from that, I don't think much has changed. If you are still against an update to an unstable version, no worries.
