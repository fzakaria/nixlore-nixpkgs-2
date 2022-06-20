From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Mon, 20 Jun 2022 09:32:53 +0000
Message-ID: <178191.rc901456296@nixpkgs.nixlore.dev>
In-Reply-To: <178191.patch.87763f281409@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev> <178191.patch.87763f281409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#discussion_r901456296
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
> @@ -37,7 +37,9 @@ done
>  
>  [ "$timeout" = "" -o "$default" = "" ] && usage
>  
> -mkdir -p $target/nixos
> +if [[ -n "@copyKernels@" ]]; then

Are you sure `copyKernels = true` causes `@copyKernels` to be empty and `copyKernels = false` causes it to be empty?

Pretty sure the boolean value is passed as string, so your check does not make sense to me.
See
https://github.com/NixOS/nixpkgs/blob/5823018b1b27b9675a51a84a7fc9cdd44327fa3e/nixos/modules/system/boot/loader/grub/install-grub.pl#L71
