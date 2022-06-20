From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Mon, 20 Jun 2022 09:23:28 +0000
Message-ID: <178191.rc901446873@nixpkgs.nixlore.dev>
In-Reply-To: <178191.patch.87763f281409@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev> <178191.patch.87763f281409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#discussion_r901446873
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -53,8 +55,9 @@ declare -A filesCopied
>  copyToKernelsDir() {
>      local src=$(readlink -f "$1")
>      # Don't copy if on same filesystem, just point to the original.
> -    if [[ $(stat -f -c %i $src) = $(stat -f -c %i $target/nixos) ]]; then
> -        echo "$src"
> +    if [[ -z "@copyKernels@" && $(stat -f -c %i $src) = $(stat -f -c %i $target/) ]]; then

`-z` (True if the length of string is zero) is the wrong check here, I think, see above comment.

Double quotes are not required inside `[[` since word splitting does not apply there.

Also, the use of a trailing slash in `$src` and `$target/` is now inconsistent.

You merely take `copyKernels = true` as hint and still don't copy files if `$src` and `$target` are on the same device/filesystem.

This behaviour a) contradicts your option's description and b) is not the same as the GRUB2 one, which simply defaults `copyKernels` to `true` if devices differ:
https://github.com/NixOS/nixpkgs/blob/5823018b1b27b9675a51a84a7fc9cdd44327fa3e/nixos/modules/system/boot/loader/grub/install-grub.pl#L99-L104
