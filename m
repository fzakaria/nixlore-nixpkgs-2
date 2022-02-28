From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Mon, 28 Feb 2022 17:01:31 +0000
Message-ID: <119049.rc816080078@nixpkgs.nixlore.dev>
In-Reply-To: <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r816080078
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -147,4 +156,202 @@ rec {
> [...]
> +
> +            rawElixir = mkOptionType {
> +              name = "rawElixir";
> +              description = "raw elixir";
> +              check = isElixirType "raw";
> +            };
> +
> +            elixirOr = other: either other rawElixir;

I'm not entirely happy with this or types that make use of this, because `either` is not a super well defined type regarding merging. E.g. check out this example where it fails to merge properly:

```nix
let
  pkgs = import ./. {};
  lib = pkgs.lib;

  elixirConf = pkgs.formats.elixirConf {};

in lib.evalModules {
  modules = [
    {
      options.foo = lib.mkOption {
        type = elixirConf.lib.types.anything;
      };

      config.foo = lib.mkMerge [
        (elixirConf.lib.mkRaw "test")
        {
          foo = "bar";
        }
      ];
    }
  ];
}
```

Evaluating this file gives
```
$ nix-instantiate --eval t.nix -A config.foo --strict
{ _elixirType = "raw"; foo = "bar"; value = "test"; }
```

Which would probably just ignore the `foo` value
