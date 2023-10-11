From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Wed, 11 Oct 2023 13:03:48 +0000
Message-ID: <260423.rc1354958925@nixpkgs.nixlore.dev>
In-Reply-To: <260423.rc1354894960@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev> <260423.rc1354894960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#discussion_r1354958925
X-GitHub-Login: ghost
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

i think that either way you're going to get some sort of error with or without autoload. without it you'll be trying to use a missing feature, so that should generate an error. with it you'll error out trying to download the plugin.

however, we are still building all the available in tree plugins for the library / cli and the default ones + httpfs for the python build.

since we do build all the in tree plugins for the library / cli that are [autoloadable](https://github.com/duckdb/duckdb/blob/401c8061c6ece35949cac58c7770cc755710ca86/scripts/generate_extensions_function.py#L298) the pluggins should never get downloaded anyway so these flags are kind of no-ops.

however -- for python build we are bundling just the default extensions + httpfs, so there are a few which could trigger an autoinstall / load which are:

- autocomplete
- excel
- inet (i think this one is ip address manipulation)
- sqlsmith
- visualizer


My personal preference is to have the flags off and not have things autoload / autoinstall so I'm happy to disable these again.
