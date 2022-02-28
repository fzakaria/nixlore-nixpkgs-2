From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Mon, 28 Feb 2022 17:03:44 +0000
Message-ID: <119049.rc816081948@nixpkgs.nixlore.dev>
In-Reply-To: <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r816081948
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -147,4 +156,202 @@ rec {
> [...]
> +            map = elixirOr (mkOptionType {
> +              name = "elixirMap";
> +              description = "elixir map";
> +              check = isElixirType "map";
> +            });
> +            # Wrap standard types, since anything in the Elixir configuration
> +            # can be raw Elixir
> +          } // lib.mapAttrs (_name: type: elixirOr type) lib.types;

This is very weird imo and doesn't work for types that are functions:

```
nix-repl> elixirConf = pkgs.formats.elixirConf {}

nix-repl> elixirConf.lib.types.attrsOf
error: value is a function while a set was expected

       at /home/infinisil/src/nixpkgs/lib/types.nix:649:24:

          648|       name = "either";
          649|       description = "${t1.description} or ${t2.description}";
             |                        ^
          650|       check = x: t1.check x || t2.check x;
```
