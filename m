From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kea: init
Date: Sat, 17 Jul 2021 20:51:11 +0000
Message-ID: <129980.rc671742300@nixpkgs.nixlore.dev>
In-Reply-To: <129980.rc671736913@nixpkgs.nixlore.dev>
References: <129980@nixpkgs.nixlore.dev> <129980.rc671736913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129980#discussion_r671742300
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kea.nix b/nixos/tests/kea.nix
> @@ -0,0 +1,73 @@
> [...]
> +          } ];
> +        };
> +      };
> +    };
> +
> +    client = { config, pkgs, ... }: {
> +      virtualisation.vlans = [ 1 ];
> +      systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";

So you can see DHCP events happening on the client side.
