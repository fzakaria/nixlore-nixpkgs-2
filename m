From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Mon, 29 May 2023 16:55:02 +0000
Message-ID: <234034.rc1209463679@nixpkgs.nixlore.dev>
In-Reply-To: <234034.rc1209428306@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev> <234034.rc1209428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#discussion_r1209463679
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -742,6 +743,40 @@ in
> [...]
> +          defaultText = "!cfg.useBootLoader";
> +          description =
> +            lib.mdDoc ''
> +              If enabled, the virtual machine will direct boot the system
> +              by passing the kernel, initrd and relevant parameters to QEMU.
> +
> +              If you want to use a bootloader, use `virtualisation.useBootLoader`,
> +              if you want to test netboot, you might be interested into disabling this.

> Are you implying I shouldn't set virtualisation.directBoot then? I think this raises more questions than it answers. The relation between directBoot and useBootLoader is already described a bit through the defaultText, isn't it? Might that be sufficient?

actually, you can set directboot and use a bootloader, you're right. I will rework that :)
