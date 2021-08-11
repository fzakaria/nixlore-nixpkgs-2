From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: support foo-over-udp encapsulation
Date: Wed, 11 Aug 2021 15:26:24 +0000
Message-ID: <133486.rc686939610@nixpkgs.nixlore.dev>
In-Reply-To: <133486.patch.3e444d4022fc@nixpkgs.nixlore.dev>
References: <133486@nixpkgs.nixlore.dev> <133486.patch.3e444d4022fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133486#discussion_r686939610
X-GitHub-Login: andir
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

This looks a bit odd. Isn't that something the module should be doing for the users? like this the user has to know how the module works as it otherwise wouldn't have the right ordering?
