From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: Take ethertypes from ebtables
Date: Sun, 30 May 2021 13:35:10 +0000
Message-ID: <124947.rc642077851@nixpkgs.nixlore.dev>
In-Reply-To: <124947.patch.964fc7cfef94@nixpkgs.nixlore.dev>
References: <124947@nixpkgs.nixlore.dev> <124947.patch.964fc7cfef94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124947#discussion_r642077851
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -160,7 +160,7 @@ in {
>        etc."qemu/bridge.conf".text = lib.concatMapStringsSep "\n" (e:
>          "allow ${e}") cfg.allowedBridges;
>        systemPackages = with pkgs; [ libressl.nc iptables cfg.package cfg.qemuPackage ];
> -      etc.ethertypes.source = "${pkgs.iptables}/etc/ethertypes";
> +      etc.ethertypes.source = "${pkgs.iptables-nftables-compat}/etc/ethertypes";

```suggestion
      etc.ethertypes.source = "${pkgs.ebtables}/etc/ethertypes";
```

Yup, somewhat expected, as this is L2 territory, so we could also use the ebtables version to be unaffected by compat shenanigans.
