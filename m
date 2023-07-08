From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/networkd: add networkd-global useDHCP option
Date: Sat, 08 Jul 2023 16:48:17 +0000
Message-ID: <242158.rc1257310653@nixpkgs.nixlore.dev>
In-Reply-To: <242158.patch.2a51da1edcbf@nixpkgs.nixlore.dev>
References: <242158@nixpkgs.nixlore.dev> <242158.patch.2a51da1edcbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242158#discussion_r1257310653
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -44,47 +44,53 @@ let
> [...]
> +        networkConfig.IPv6PrivacyExtensions = "kernel";
> +      };
> +      networks."99-wireless-client-dhcp" = {
> +        # Like above, but this is much more likely to be correct.
> +        matchConfig.WLANInterfaceType = "station";
> +        DHCP = "yes";
> +        linkConfig.RequiredForOnline =
> +          lib.mkDefault config.systemd.network.wait-online.anyInterface;

While you're here, it seems like a bug that this uses `config.systemd.network.wait-online.anyInterface` instead of `networkCfg.wait-online.anyInterface`.
