From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sat, 09 Dec 2023 16:17:50 +0000
Message-ID: <179962.rc1421441347@nixpkgs.nixlore.dev>
In-Reply-To: <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r1421441347
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -102,7 +113,12 @@ let
> [...]
>         else ./patches/disable-resolve_symlinks.patch)
>        ./patches/less-is-more.patch
> -      ./patches/hardcode-pgxs-path.patch
> +
> +      # Hardcode the path to pgxs and other dirs so that pg_config returns the path in the package,
> +      # rather than one relative to the location pg_config was executed in.
> +      # The placeholders are resolved in postPatch.
> +      ./patches/hardcode-pg_config-paths.patch

Since a relative path is used for most of the values here, isn't this orthogonal to the rest of the changes? Asking because if all of that needs more discussion, this could be introduced first on its own.
