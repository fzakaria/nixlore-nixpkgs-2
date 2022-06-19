From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Sun, 19 Jun 2022 18:40:36 +0000
Message-ID: <178191.rc901143418@nixpkgs.nixlore.dev>
In-Reply-To: <178191.patch.87763f281409@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev> <178191.patch.87763f281409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#discussion_r901143418
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -52,7 +52,13 @@ declare -A filesCopied
>  
>  copyToKernelsDir() {
>      local src=$(readlink -f "$1")
> -    local dst="$target/nixos/$(cleanName $src)"
> +    # Don't copy if on same filesystem, just point to the original.
> +    if [[ $(stat -f -c %i $src) = $(stat -f -c %i $target/nixos) ]]; then

`-c %d` or `-c %D` would be more in line with
https://github.com/NixOS/nixpkgs/blob/5823018b1b27b9675a51a84a7fc9cdd44327fa3e/nixos/modules/system/boot/loader/grub/install-grub.pl#L99-L104
but the filesystem id should be equally safe.
