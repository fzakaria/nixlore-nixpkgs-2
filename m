From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: add support for Auth RPC CLI flags
Date: Mon, 22 Aug 2022 13:55:58 +0000
Message-ID: <187876.rc951472791@nixpkgs.nixlore.dev>
In-Reply-To: <187876.patch.54b76185d828@nixpkgs.nixlore.dev>
References: <187876@nixpkgs.nixlore.dev> <187876.patch.54b76185d828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187876#discussion_r951472791
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
> @@ -61,6 +61,35 @@ let
> [...]
> +        vhosts = mkOption {
> +          type = types.nullOr (types.listOf types.str);
> +          default = ["localhost"];
> +          description = lib.mdDoc "List of virtual hostnames from which to accept requests.";
> +          example = ["localhost" "geth.example.org"];
> +        };
> +
> +        jwtsecret = mkOption {

`jwtSecret` would be a better name
