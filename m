From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Sat, 30 Apr 2022 08:34:32 +0000
Message-ID: <167327.rc862330648@nixpkgs.nixlore.dev>
In-Reply-To: <167327.rc861737688@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev> <167327.rc861737688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#discussion_r862330648
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -92,6 +86,40 @@ in
> [...]
> +          matchConfig.WLANInterfaceType = "station";
> +          DHCP = "yes";
> +          linkConfig.RequiredForOnline = lib.mkDefault false;
> +          # We also set the route metric to one more than the default
> +          # of 1024, so that Ethernet is preferred if both are
> +          # available.
> +          dhcpV4Config.RouteMetric = 1025;
> +          ipv6AcceptRAConfig.RouteMetric = 1025;

I'm a bit confused, why did the test pass if this was an issue? :|
