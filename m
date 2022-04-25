From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add systemd stage 1 support
Date: Mon, 25 Apr 2022 22:09:05 +0000
Message-ID: <170136.rc858065104@nixpkgs.nixlore.dev>
In-Reply-To: <170136.rc858055926@nixpkgs.nixlore.dev>
References: <170136@nixpkgs.nixlore.dev> <170136.rc858055926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170136#discussion_r858065104
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -143,7 +146,88 @@ in
> [...]
> +
> +    # Insert required udev rules. We take stage 2 systemd because the udev
> +    # rules are only generated when building with logind.
> +    boot.initrd.services.udev.packages = [ (pkgs.runCommand "initrd-plymouth-udev-rules" {} ''
> +      mkdir -p $out/etc/udev/rules.d
> +      cp ${config.systemd.package.out}/lib/udev/rules.d/{70-uaccess,71-seat}.rules $out/etc/udev/rules.d
> +      sed -i '/loginctl/d' $out/etc/udev/rules.d/71-seat.rules
> +    '') ];

Yea I just tested it. Adding `withLogind = true;` to `systemdStage1` left a minimal qemu-vm initrd at the same size of 13M. I also tried setting `systemdStage1 = systemd` just to see what would happen and *shockingly* it's only 16M.
