From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Tue, 08 Nov 2022 21:49:22 +0000
Message-ID: <184833.rc1017147074@nixpkgs.nixlore.dev>
In-Reply-To: <184833.patch.d8c928b42291@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.patch.d8c928b42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1017147074
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/osk-sdl.nix b/nixos/modules/system/boot/osk-sdl.nix
> @@ -0,0 +1,92 @@
> [...]
> +    ];
> +    boot.initrd.availableKernelModules = [
> +      # See also:
> +      # https://salsa.debian.org/DebianOnMobile-team/osk-sdl/-/blob/debian/master/debian/initramfs/hooks/osk-sdl#L57
> +      # https://wiki.archlinux.org/title/kernel_mode_setting#Early_KMS_start
> +
> +      "evdev" # for entering pw
> +      "virtio-gpu" # for qemu

This probably belongs in qemu-vm.nix or something.
