From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Wed, 04 Jan 2023 10:37:29 +0000
Message-ID: <208227.rc1061347360@nixpkgs.nixlore.dev>
In-Reply-To: <208227.rc1059163854@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.rc1059163854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1061347360
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -39,12 +39,10 @@ let
> [...]
> -      nullOr (oneOf [ bool int float str (attrsOf elixirValue') (listOf elixirValue') ]) // {
> -        description = "Elixir value";
> -      };
> -  in elixirValue';
> +  elixirValue = with types; recursive (t:
> +    nullOr (oneOf [ bool int float str (attrsOf t) (listOf t) ])) // {
> +      description = "Elixir value";
> +    };

@illdefined any reason you used `format.type` in some places and `elixirValue` in others? Can I just remove `elixirValue`?
