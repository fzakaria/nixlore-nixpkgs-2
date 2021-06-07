From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] postgresqlPackages.pg_partman: add patch for CVE-2021-33204
Date: Mon, 07 Jun 2021 16:18:16 +0000
Message-ID: <125088.rc646745172@nixpkgs.nixlore.dev>
In-Reply-To: <125088.patch.d9b8852de59e@nixpkgs.nixlore.dev>
References: <125088@nixpkgs.nixlore.dev> <125088.patch.d9b8852de59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125088#discussion_r646745172
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_partman.nix b/pkgs/servers/sql/postgresql/ext/pg_partman.nix
> @@ -13,6 +13,18 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "CVE-2021-33204.patch";
> +      url = "https://github.com/pgpartman/pg_partman/commit/0b6565ad378c358f8a6cd1d48ddc482eb7f854d3.patch";
> +      includes = [
> +        "sql/functions/check_name_length.sql"
> +        "sql/tables/tables.sql"

>  -- Fixed security issue that could allow arbitrary code execution using SECURITY DEFINER functions. Set explicit search_path to avoid this. Thanks to Github user @tapioaiven of Aiven Ltd for reporting the issue.

We only need these two files to clear the security vulnerability. LGTM.
