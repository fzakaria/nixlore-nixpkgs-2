From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Wed, 29 Jul 2020 22:43:13 +0000
Message-ID: <93700.rc462632006@nixpkgs.nixlore.dev>
In-Reply-To: <93700.patch.95440f040eac@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev> <93700.patch.95440f040eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#discussion_r462632006
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -110,29 +94,36 @@ in {
> [...]
> -            RPC user information for JSON-RPC connnections.
> -          '';
> +          type = types.attrsOf (types.submodule rpcUserOpts);
> +          description = "RPC user information for JSON-RPC connnections.";
>          };
>        };
>  
> +      pidFile = mkOption {

Why does this need to be configurable?
