From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc-container: ensure /sbin/init is updated on nixos-rebuild boot
Date: Mon, 15 May 2023 12:15:23 +0000
Message-ID: <231097.rc1193751697@nixpkgs.nixlore.dev>
In-Reply-To: <231097.rc1190083826@nixpkgs.nixlore.dev>
References: <231097@nixpkgs.nixlore.dev> <231097.rc1190083826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231097#discussion_r1193751697
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -161,6 +161,11 @@ in
>        extraCommands = "mkdir -p proc sys dev";
>      };
>  
> +    system.build.installBootLoader = pkgs.writeScript "install-lxd-sbin-init.sh" ''
> +      #!${pkgs.runtimeShell}
> +      ln -fs "$1/init" /sbin/init

The boot loader scripts, like [init-script](https://github.com/NixOS/nixpkgs/blob/363465f8f9d3b335f9ddb86a895023974d678a9d/nixos/modules/system/boot/loader/init-script/init-script-builder.sh#L13), [systemd-boot](https://github.com/NixOS/nixpkgs/blob/363465f8f9d3b335f9ddb86a895023974d678a9d/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L67), [raspberrypi](https://github.com/NixOS/nixpkgs/blob/363465f8f9d3b335f9ddb86a895023974d678a9d/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh#L21), [grub](https://github.com/NixOS/nixpkgs/blob/363465f8f9d3b335f9ddb86a895023974d678a9d/nixos/modules/system/boot/loader/grub/install-grub.pl#L19), [extlinux](https://github.com/NixOS/nixpkgs/blob/363465f8f9d3b335f9ddb86a895023974d678a9d/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh#L29), [generations-dir-builder](https://github.com/NixOS/nixpkgs/blob/363465f8f9d3b335f9ddb86a895023974d678a9d/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh#L8).

Every single boot loader we have adds a script to `system.build.installBootLoader` which then receives the actual path to the generation, not `/run/current-system/sw/`, and operates based on that. So I'm trying to understand the motivation to do it differently here.
