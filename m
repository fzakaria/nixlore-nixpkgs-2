From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Wed, 29 Nov 2023 18:55:17 +0000
Message-ID: <257525.rc1409737308@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1409655233@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1409655233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1409737308
X-GitHub-Login: RaitoBezarius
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

@philiptaron Are you certain that `/run` is available at this step? Also, how do you handle the fact that the key could be leaked? `/run` continues to persist and it is not cleared before a long time.
