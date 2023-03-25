From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sat, 25 Mar 2023 00:43:54 +0000
Message-ID: <169116.rc1148176118@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.748f1329fcee@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.748f1329fcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1148176118
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -28,9 +28,160 @@ let
> [...]
> +      linkConfig.RequiredForOnline =
> +        lib.mkDefault config.systemd.network.wait-online.anyInterface;
> +      networkConfig.IPv6PrivacyExtensions = "kernel";
> +      # We also set the route metric to one more than the default
> +      # of 1024, so that Ethernet is preferred if both are
> +      # available.
> +      dhcpV4Config.RouteMetric = 1025;
> +      ipv6AcceptRAConfig.RouteMetric = 1025;

`ipv6AcceptRAConfig` only applies to configuration via ipv6 router advertisements. You might want to replace this with `dhcpV6Config`, which [triggers for both](https://www.freedesktop.org/software/systemd/man/systemd.network.html#DHCP=) ipv6 RA and "true" dhcpv6.

I just noticed that this code block was moved, not added. Comment still applies though.
