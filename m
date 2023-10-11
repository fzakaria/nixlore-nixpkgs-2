From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Wed, 11 Oct 2023 12:34:31 +0000
Message-ID: <260423.rc1354894960@nixpkgs.nixlore.dev>
In-Reply-To: <260423.patch.ba63d2f8da23@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev> <260423.patch.ba63d2f8da23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#discussion_r1354894960
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
> @@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DDUCKDB_EXTENSION_CONFIGS=${src}/.github/config/in_tree_extensions.cmake"
> +    "-DENABLE_EXTENSION_AUTOINSTALL=1"
> +    "-DENABLE_EXTENSION_AUTOLOADING=1"

This behavior makes using DuckDB in `nix run` or `nix develop --ignore-environment` difficult, because a query will try to download and install extensions from the internet without having internet access.

Personally I'd rather have as many extensions shipped with the default build as possible rather than have queries fail that would otherwise succeed.
