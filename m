From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Sat, 30 Apr 2022 08:41:21 +0000
Message-ID: <167327.rc862331224@nixpkgs.nixlore.dev>
In-Reply-To: <167327.patch.f4e5bd806439@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev> <167327.patch.f4e5bd806439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#discussion_r862331224
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -581,17 +581,19 @@ sub multiLineList {
> [...]
> -  # The global useDHCP flag is deprecated, therefore explicitly set to false here.
> -  # Per-interface useDHCP will be mandatory in the future, so this generated config
> -  # replicates the default behaviour.
> -  networking.useDHCP = lib.mkDefault false;
> +  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
> +  # (the default) this is the recommended approach. When using systemd-networkd it's
> +  # still possible to use this option, but it's recommended to explicitly set it
> +  # per-interface using `networking.interfaces.<interface>.useDHCP`.

I'd say that the optimal configuration is to have _both_ when using networkd: explicit useDHCP per interface for the ones that should be configured for `network-online.target`, because they're the ones usually used for internet access, _and_ global useDHCP for any extra interfaces that are used occasionally. This is what nixos-generate-config should generate IMHO.
