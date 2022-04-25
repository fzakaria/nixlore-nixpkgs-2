From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: Add systemd stage 1 support
Date: Mon, 25 Apr 2022 22:01:58 +0000
Message-ID: <170136.rc858061367@nixpkgs.nixlore.dev>
In-Reply-To: <170136.rc858055926@nixpkgs.nixlore.dev>
References: <170136@nixpkgs.nixlore.dev> <170136.rc858055926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170136#discussion_r858061367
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

Honestly the way that we selectively copy elements of systemd in, enabling logind but not including it might be inconsequential. Enabling cryptsetup did have a noticeable cost to initrd size though, so it might be a problem
