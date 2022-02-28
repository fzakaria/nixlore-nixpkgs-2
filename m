From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Mon, 28 Feb 2022 16:40:53 +0000
Message-ID: <119049.rc816061774@nixpkgs.nixlore.dev>
In-Reply-To: <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r816061774
X-GitHub-Login: infinisil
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

Although from this here it looks like an elixir map is actually more expressive than just a Nix attribute set, because the `toElixir name` here will always be just a string. Can elixir maps also have non-string keys?
