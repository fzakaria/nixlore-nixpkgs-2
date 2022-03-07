From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Mon, 07 Mar 2022 22:28:56 +0000
Message-ID: <163009.rc821157816@nixpkgs.nixlore.dev>
In-Reply-To: <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r821157816
X-GitHub-Login: pennae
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

this should probably allow `null` to allow default nbd-server behaviour of listening on everything. might even be a good idea to make that the default.
