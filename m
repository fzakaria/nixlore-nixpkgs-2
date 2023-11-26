From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sun, 26 Nov 2023 16:39:35 +0000
Message-ID: <257525.rc1405431531@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1405431531
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -1081,6 +1096,35 @@ in
> [...]
> +            ];
> +            wants = [ "systemd-udev-settle.service" ] ++ optional clevis.useTang "network-online.target";
> +            after = [ "systemd-modules-load.service" "systemd-udev-settle.service" ] ++ optional clevis.useTang "network-online.target";
> +            script = ''
> +              mkdir -p /clevis-${name}
> +              mount -t ramfs none /clevis-${name}
> +              clevis decrypt < /etc/clevis/${name}.jwe > /clevis-${name}/decrypted
> +              chmod 400 /clevis-${name}/decrypted

**security**: use `umask 400` rather than `chmod` after the moment.
