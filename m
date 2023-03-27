From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 27 Mar 2023 20:13:28 +0000
Message-ID: <169116.rc1149744679@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1148176118@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1148176118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1149744679
X-GitHub-Login: ElvishJerricco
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

Yea as you noted, this code was moved, not added. If this should be changed, let's do that in a different PR.
