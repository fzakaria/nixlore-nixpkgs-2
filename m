From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plausible: Fix shell scripting errors, runtime fixes
Date: Wed, 14 Jul 2021 12:00:39 +0000
Message-ID: <130062.rc669546795@nixpkgs.nixlore.dev>
In-Reply-To: <130062.patch.6de23b983d26@nixpkgs.nixlore.dev>
References: <130062@nixpkgs.nixlore.dev> <130062.patch.6de23b983d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130062#discussion_r669546795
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

instead of adding a patch,, how about updating plausible to an unstable version ? (trying to use the current master for example)
There are a couple of things that work differently, but I would be happy to details the changes (the ones I followed).
