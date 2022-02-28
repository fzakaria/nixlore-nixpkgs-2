From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Mon, 28 Feb 2022 17:32:36 +0000
Message-ID: <119049.rc816105492@nixpkgs.nixlore.dev>
In-Reply-To: <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev> <119049.patch.39fb17a7ed0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#discussion_r816105492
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

Currently the main `elixirConf.type` just uses the standard `lib.types.*` for checking and merging, meaning that values constructed with `mkRaw` is not taken into account, which messes up the merging of values.
