From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sun, 26 Nov 2023 16:36:40 +0000
Message-ID: <257525.rc1405431111@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1405431111
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
> @@ -0,0 +1,107 @@
> [...]
> +        message = ''
> +          No filesystem or LUKS device with the name ${device} is declared in your configuration.'';
> +      })
> +      cfg.devices));
> +
> +
> +    warnings =
> +      if cfg.useTang && !config.boot.initrd.network.enable && !config.boot.initrd.systemd.network.enable

nit: that's exactly what `lib.optional` give you.
nit: `cfg.useTag -> !(cfg.boot.initrd.network.enable || cfg.boot.initrd.systemd.network.enable)` is more readable to me but I may be wrong in the conditional.
