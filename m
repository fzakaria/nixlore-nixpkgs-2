From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sat, 25 Nov 2023 17:15:18 +0000
Message-ID: <257525.rc1405177154@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1399577550@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1399577550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1405177154
X-GitHub-Login: JulienMalka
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

Yes
