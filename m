From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Sun, 19 Jun 2022 21:32:53 +0000
Message-ID: <178191.rc901159952@nixpkgs.nixlore.dev>
In-Reply-To: <178191.rc901143418@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev> <178191.rc901143418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#discussion_r901159952
X-GitHub-Login: dnr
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

Yeah, I actually had `%D` in my personal version but when I was cleaning up for PR, decided to go with the filesystem id since it seems to have a lot more bits. I'm not sure what the "best" answer is. To be truly accurate, maybe it should just attempt to make a hard-link and then remove it :)
