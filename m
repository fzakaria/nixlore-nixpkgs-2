From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: support foo-over-udp encapsulation
Date: Thu, 12 Aug 2021 02:01:57 +0000
Message-ID: <133486.rc687313058@nixpkgs.nixlore.dev>
In-Reply-To: <133486.rc686939610@nixpkgs.nixlore.dev>
References: <133486@nixpkgs.nixlore.dev> <133486.rc686939610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133486#discussion_r687313058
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

on further examination it looks like the entire `peer` option is extremely fraught. setting it causes the kernel to implicitly set `local` as well, which messes up fou removal in the scripted setup (and in networkd we haven't added `peer` anyway because we couldn't find a way encode the "create this netdev only when address X is available" thing)

just going to remove the `peer` option entirely, especially since it's so much easier to configure something with similar or better effect in the firewall.
