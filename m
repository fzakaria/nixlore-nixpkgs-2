From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Fri, 20 Oct 2023 17:56:24 +0000
Message-ID: <260423.rc1367339813@nixpkgs.nixlore.dev>
In-Reply-To: <260423.rc1367326869@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev> <260423.rc1367326869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#discussion_r1367339813
X-GitHub-Login: ghost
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

this is the `stdenv.mkDerivation` and if i am reading the code correctly it looks like the default is [lib.platforms.all](https://github.com/NixOS/nixpkgs/blob/e6910fd16e77f1f5f15cd5e22d725d6afd6ef5ee/pkgs/stdenv/generic/default.nix#L138). The python module is as you suggest, there is no platform set in the meta attribute.
