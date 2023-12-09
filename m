From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sat, 09 Dec 2023 23:58:09 +0000
Message-ID: <179962.rc1421611033@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc1421441347@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc1421441347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r1421611033
X-GitHub-Login: jtojnar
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

I guess it could be split to a separate commit (using `@out@` instead of `@dev@` and then this commit would just replace the output placeholder) but I do not see much of a point. This offers no benefit without the output splitting.
