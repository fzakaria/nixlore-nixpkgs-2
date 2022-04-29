From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Fri, 29 Apr 2022 12:02:11 +0000
Message-ID: <167327.rc861737688@nixpkgs.nixlore.dev>
In-Reply-To: <167327.patch.aa849e147859@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev> <167327.patch.aa849e147859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#discussion_r861737688
X-GitHub-Login: Ma27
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

AFAIU we need to whitelist `RouteMetric` here for `IPv6AcceptRA`: https://github.com/mayflower/nixpkgs/commit/bedb4f214d1b6ea6d89ce1b499376e6d4e5a2a95
