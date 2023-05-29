From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Mon, 29 May 2023 15:47:20 +0000
Message-ID: <234034.rc1209428306@nixpkgs.nixlore.dev>
In-Reply-To: <234034.patch.610f60231fde@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev> <234034.patch.610f60231fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#discussion_r1209428306
X-GitHub-Login: roberth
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

Use a period `.` to separate sentences.

> If you want to use a bootloader, use `virtualisation.useBootLoader`,

Are you implying I shouldn't set `virtualisation.directBoot` then? I think this raises more questions than it answers. The relation between `directBoot` and `useBootLoader` is already described a bit through the `defaultText`, isn't it? Might that be sufficient?

> if you want to test netboot, you might be interested into disabling this.

"this" is ambiguous.

Question: what if the boot "method" of qemu was specified through an `enum ["net", "kernel", "drive"]` or something? Would that make sense? Would that be easier or harder to implement?
Note that `enum`s can be extended through option merging, so other boot methods could be separated into separate modules that add themselves to the enum by saying `virtualisation.bootMethod = mkOption { type = enum ["net"]; }` for example.
At some point it's better to require the user to be explicit rather than trying to guess based on the options they've set. I've experienced that in arion (although admittedly not implemented this change there yet). Has the time come to make this change here?
