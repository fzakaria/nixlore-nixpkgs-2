From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: configure /etc/systemd/networkd.conf
Date: Tue, 29 Mar 2022 12:54:51 +0000
Message-ID: <163958.rc837439543@nixpkgs.nixlore.dev>
In-Reply-To: <163958.patch.f47caf769b07@nixpkgs.nixlore.dev>
References: <163958@nixpkgs.nixlore.dev> <163958.patch.f47caf769b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163958#discussion_r837439543
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1696,7 +1811,8 @@ let
>    unitFiles = listToAttrs (map (name: {
>      name = "systemd/network/${name}";
>      value.source = "${cfg.units.${name}.unit}/${name}";
> -  }) (attrNames cfg.units));
> +  }) (attrNames cfg.units)) // {
> +  };

Forgot to remove this?
