From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Mon, 28 Feb 2022 17:08:51 +0000
Message-ID: <119049.rc816086097@nixpkgs.nixlore.dev>
In-Reply-To: <119049.rc816061774@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.rc816061774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r816086097
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -147,4 +156,202 @@ rec {
> [...]
> +        if _elixirType == "map" then elixirMap value else
> +        if _elixirType == "tuple" then tuple value else
> +        abort "formats.elixirConf: should never happen (_elixirType = ${_elixirType})";
> +
> +      elixirMap = set:
> +        let
> +          toEntry = name: value: "${toElixir name} => ${toElixir value}";
> +          entries = concatStringsSep ", " (mapAttrsToList toEntry set);

Elixir maps can have arbitrary types as keys, but I think it is rare enough in practice, so we can let users use the `mkRaw` escape hatch for these cases
