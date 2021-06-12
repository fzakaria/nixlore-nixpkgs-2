From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sd-image-riscv64-qemu: init
Date: Sat, 12 Jun 2021 06:46:31 +0000
Message-ID: <125451.rc650355858@nixpkgs.nixlore.dev>
In-Reply-To: <125451.rc649926359@nixpkgs.nixlore.dev>
References: <125451@nixpkgs.nixlore.dev> <125451.rc649926359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125451#discussion_r650355858
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -96,6 +97,12 @@ addEntry() {
>      fi
>      echo "  LINUX ../nixos/$(basename $kernel)"
>      echo "  INITRD ../nixos/$(basename $initrd)"
> +    echo "  APPEND init=$path/init $extraParams"

I think we should. I am a bit paranoid when it comes to bootloader generator scripts. It is critical code since messing up them mean one can no longer rollback. This is the first time I am reviewing the extlinux-conf-builder.
What I am missing also right now is a file system sync at the very end of the boot directory.
This is crucial when the filesystem has no journal i.e. vfat. Some firmware might reject a fat32 filesystem with the dirty bit set hence the filesystem should be synched afterwards to leave the system for a shorter period of time in a critical state.
