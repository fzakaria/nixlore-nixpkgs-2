From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Thu, 30 Jul 2020 08:21:56 +0000
Message-ID: <93700.rc462831493@nixpkgs.nixlore.dev>
In-Reply-To: <93700.rc462632006@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev> <93700.rc462632006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#discussion_r462831493
X-GitHub-Login: 1000101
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

It kind of [was there before](https://github.com/NixOS/nixpkgs/blame/55079328c219fb53f3120a34fdba3a80d3be601b/nixos/modules/services/networking/bitcoind.nix#L29), so I didn't want to scratch it completely. I was aiming for as least incompatibility as I could. But you're right and it doesn't need to be that way.
