From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Mon, 28 Feb 2022 17:36:07 +0000
Message-ID: <119049.rc816108095@nixpkgs.nixlore.dev>
In-Reply-To: <119049.rc816105492@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.rc816105492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r816108095
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -147,4 +156,202 @@ rec {
> [...]
> +          types = with lib.types; let
> +            isElixirType = type: x: (x._elixirType or "") == type;
> +
> +            rawElixir = mkOptionType {
> +              name = "rawElixir";
> +              description = "raw elixir";
> +              check = isElixirType "raw";
> +            };

Here's another example of how merging is messed up:

```
nix-repl> elixirConf = pkgs.formats.elixirConf {}                                                        

nix-repl> elixirConf.lib.types.rawElixir.merge [] [{ value = elixirConf.lib.mkRaw "foo"; } { value = elixirConf.lib.mkRaw "bar"; }]
{ _elixirType = "raw"; value = "bar"; }
```

(one definition gets ignored)
