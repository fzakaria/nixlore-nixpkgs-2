From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sd-image-riscv64-qemu: init
Date: Fri, 11 Jun 2021 22:57:27 +0000
Message-ID: <125451.rc650301843@nixpkgs.nixlore.dev>
In-Reply-To: <125451.rc649926359@nixpkgs.nixlore.dev>
References: <125451@nixpkgs.nixlore.dev> <125451.rc649926359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125451#discussion_r650301843
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -96,6 +97,12 @@ addEntry() {
>      fi
>      echo "  LINUX ../nixos/$(basename $kernel)"
>      echo "  INITRD ../nixos/$(basename $initrd)"
> +    echo "  APPEND init=$path/init $extraParams"

I don't think so. Perhaps we can add an "SD card image" for x86 that enables `boot.loader.generic-extlinux-compatible` and add a test to `boot.nix` with U-Boot as the BIOS? I don't have much experience with the tests, though.
