From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/networkd: add networkd-global useDHCP option
Date: Sat, 08 Jul 2023 16:47:40 +0000
Message-ID: <242158.rc1257310606@nixpkgs.nixlore.dev>
In-Reply-To: <242158.patch.2a51da1edcbf@nixpkgs.nixlore.dev>
References: <242158@nixpkgs.nixlore.dev> <242158.patch.2a51da1edcbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242158#discussion_r1257310606
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -44,47 +44,53 @@ let
> [...]
> +        # means "sufficient for online", so we can enable it.
> +        # Otherwise, don't block the network coming online because of default networks.
> +        matchConfig.Name = [ "en*" "eth*" ];
> +        DHCP = "yes";
> +        linkConfig.RequiredForOnline =
> +          lib.mkDefault (if initrd
> +          then config.boot.initrd.systemd.network.wait-online.anyInterface
> +          else config.systemd.network.wait-online.anyInterface);

`networkCfg.wait-online.anyInterface`?
