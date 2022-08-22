From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: add support for Auth RPC CLI flags
Date: Mon, 22 Aug 2022 15:08:31 +0000
Message-ID: <187876.rc951559822@nixpkgs.nixlore.dev>
In-Reply-To: <187876.rc951472791@nixpkgs.nixlore.dev>
References: <187876@nixpkgs.nixlore.dev> <187876.rc951472791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187876#discussion_r951559822
X-GitHub-Login: jakubgs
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

All other arguments except for `extraArgs` don't use camel case, and this way they match how they are typed in the CLI flags themselves. Because of that I don't think it makes sense to use camel case just for that one.
