From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Mon, 12 Dec 2022 13:23:03 +0000
Message-ID: <203011.rc1045822215@nixpkgs.nixlore.dev>
In-Reply-To: <203011.rc1045809318@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.rc1045809318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1045822215
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat-iptables.nix b/nixos/modules/services/networking/nat-iptables.nix
> @@ -0,0 +1,193 @@
> [...]
> +    (mkIf config.networking.nat.enable {
> +
> +      networking.firewall = mkIf config.networking.firewall.enable {
> +        extraCommands = setupNat;
> +        extraStopCommands = flushNat;
> +      };
> +
> +      systemd.services = mkIf (!config.networking.firewall.enable) { nat = {

This file is copied from the old `nat.nix`. I'll format it using `nixpkgs-fmt`.
