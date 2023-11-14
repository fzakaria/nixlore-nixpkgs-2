From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Tue, 14 Nov 2023 14:04:33 +0000
Message-ID: <260241.rc1392631114@nixpkgs.nixlore.dev>
In-Reply-To: <260241.rc1390495288@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev> <260241.rc1390495288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#discussion_r1392631114
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1241,6 +1246,13 @@ in
>            noCheck = true; # fsck fails on a r/o filesystem
>          };
>        }
> +      (lib.optionalAttrs setupXbootldr {
> +        "/efi" = {
> +          device = "/dev/disk/by-label/${espFilesystemLabel}";
> +          fsType = "vfat";
> +          noCheck = true; # fsck fails on a r/o filesystem

> Why is it RO here?

Not sure. I just mirrored the `/boot` entry above this.

> Arguably, this could be set by the bootloader directly, not sure if this is something the test framework has to do itself?

I think it's better to do it here in one place. If `setupXbootldr` is true, the VM should mount all the boot partitions created in the disk image.
