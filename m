From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Tue, 08 Mar 2022 00:49:56 +0000
Message-ID: <163009.rc821229094@nixpkgs.nixlore.dev>
In-Reply-To: <163009.rc821157816@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.rc821157816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r821229094
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
> @@ -0,0 +1,87 @@
> [...]
> +                  example = "10.10.0.0/24";
> +                  description = "Subnet that is authorized to connect for this device.";
> +                };
> +              };
> +            });
> +        };
> +
> +        listenAddress = mkOption {

Done and it's now the default.

I did something similar to the `authSubnet` option: it's now called `allowAddresses`, it's a list, and it defaults to `null`, which means anyone is allowed to connect to the export.

There are warnings in the docs about the default values allowing everything.
