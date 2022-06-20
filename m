From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Mon, 20 Jun 2022 18:43:05 +0000
Message-ID: <178191.rc901933838@nixpkgs.nixlore.dev>
In-Reply-To: <178191.rc901446873@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev> <178191.rc901446873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#discussion_r901933838
X-GitHub-Login: dnr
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

I believe the logic is correct.

Double-quotes aren't required for a variable substitution (with `$`), but I think they are required here since the substitution is being done by substituteAll, before bash sees the script. No quotes and copyKernels = false would produce `if [[ -z && $(stat ...` ,which I don't trust bash to interpret correctly.

The trailing slash is to emphasize that I want to ask about the filesystem inside $target and not the one containing it. It's not required though, I can remove it.

copyKernels = false is the hint. Cases:

copyKernels = false and same fs -> true && true -> take this branch -> do not copy
copyKernels = false and different fs -> true && false -> don't take this branch -> copy
copyKernels = true and same fs -> false && true -> '' -> copy
copyKernels = true and different fs -> false && false -> '' -> copy

The code doesn't change the value of any copyKernels variables (it's already been substituted out of the script) but it acts as if it was true. It's extra-confusing because this if branch is the don't-copy branch.
