From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: support foo-over-udp encapsulation
Date: Wed, 11 Aug 2021 15:22:59 +0000
Message-ID: <133486.rc686936639@nixpkgs.nixlore.dev>
In-Reply-To: <133486.patch.3e444d4022fc@nixpkgs.nixlore.dev>
References: <133486@nixpkgs.nixlore.dev> <133486.patch.3e444d4022fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133486#discussion_r686936639
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -444,8 +443,26 @@ let
> [...]
> -      nodes.client1 = node { address4 = "192.168.1.1"; remote = "192.168.1.2"; address6 = "fc00::1"; };
> -      nodes.client2 = node { address4 = "192.168.1.2"; remote = "192.168.1.1"; address6 = "fc00::2"; };
> +      nodes.client1 = args@{ pkgs, ... }:
> +        mkMerge [
> +          (node { address4 = "192.168.1.1"; remote = "192.168.1.2"; address6 = "fc00::1"; } args)
> +          {
> +            networking = {
> +              firewall.enable = false;

Maybe explain the asymetric setup here regarding firewalling? Might be good for future readers.
