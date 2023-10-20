From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Fri, 20 Oct 2023 17:43:43 +0000
Message-ID: <260423.rc1367326869@nixpkgs.nixlore.dev>
In-Reply-To: <260423.patch.ba63d2f8da23@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev> <260423.patch.ba63d2f8da23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#discussion_r1367326869
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
> @@ -106,10 +106,12 @@ stdenv.mkDerivation rec {
> [...]
> +    changelog = "https://github.com/duckdb/duckdb/releases/tag/v${version}";
>      description = "Embeddable SQL OLAP Database Management System";
> +    homepage = "https://duckdb.org/";
>      license = licenses.mit;
> -    platforms = platforms.all;
> +    mainProgram = "duckdb";
>      maintainers = with maintainers; [ costrouc cpcloud ];
> +    platforms = platforms.all;

```suggestion
```
Defaults to `python.meta.platforms`, which is more reasonable than `platforms.all`.
