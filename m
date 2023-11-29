From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Wed, 29 Nov 2023 20:28:58 +0000
Message-ID: <257525.rc1409830559@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1409655233@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1409655233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1409830559
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -894,6 +896,19 @@ in
>              '';
>            };
>          };
> +
> +        config = mkIf (clevis.enable && (hasAttr name clevis.devices)) {
> +          preOpenCommands = mkIf (!systemd.enable) ''
> +            mkdir -p /clevis-${name}
> +            mount -t ramfs none /clevis-${name}

Setting up `/run` and co. is pretty much the [first thing that scripted initrd does](https://github.com/NixOS/nixpkgs/blob/faef749c0ea170adc9618838fcf58b144d2ae2fc/nixos/modules/system/boot/stage-1-init.sh#L149) (after setting up some shell functions), and systemd initrd does it before even starting generators.

But yes, we still very much should not use `/run` because A) it can leak to stage 2, and B) it can leak to swap in the worst of cases. `ramfs` cannot be swapped.
