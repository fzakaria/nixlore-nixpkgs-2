From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: support foo-over-udp encapsulation
Date: Thu, 12 Aug 2021 01:24:39 +0000
Message-ID: <133486.rc687298308@nixpkgs.nixlore.dev>
In-Reply-To: <133486.rc686939610@nixpkgs.nixlore.dev>
References: <133486@nixpkgs.nixlore.dev> <133486.rc686939610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133486#discussion_r687298308
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -380,6 +380,50 @@ let
> [...]
> +              { port = 9003; local.address = "192.168.1.1"; };
> +            fou4 = mkIf (!networkd)
> +              { port = 9004; local = { address = "192.168.1.1"; dev = "eth1"; }; };
> +            fou5 = mkIf (!networkd)
> +              { port = 9005; peer = { address = "192.168.1.2"; port = 9105; }; };
> +          };
> +        };
> +        systemd.services =

ideally yes! couldn't figure out a way to do it though, except for the case of `local.dev` being set (where we add a dependency to static address configuration). configuring a FOU with `local` set makes the kernel `bind()` on that address, likewise setting `peer` will cause a `connect()`. if there's a good way to wait for specific addresses to be configured/reachable (haven't found any, especially with networkd), it should definitely go here though
