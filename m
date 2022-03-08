From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Tue, 08 Mar 2022 20:34:06 +0000
Message-ID: <163009.rc822048212@nixpkgs.nixlore.dev>
In-Reply-To: <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r822048212
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nbd.nix b/nixos/tests/nbd.nix
> @@ -0,0 +1,90 @@
> [...]
> +            };
> +          };
> +          listenAddress = "0.0.0.0";
> +          listenPort = listenPort;
> +        };
> +
> +        systemd.services.nbd-server.serviceConfig.BindPaths =
> +          [ "/vault-pub.disk" "/vault-priv.disk" ];

is this necessary? if so we'd better do that in the service definition from the module.
