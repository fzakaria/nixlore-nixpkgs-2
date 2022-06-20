From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Mon, 20 Jun 2022 18:29:08 +0000
Message-ID: <178191.rc901926866@nixpkgs.nixlore.dev>
In-Reply-To: <178191.rc901456296@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev> <178191.rc901456296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#discussion_r901926866
X-GitHub-Login: dnr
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

I was using [generations-dir-builder.sh](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/generations-dir/generations-dir-builder.sh) and [raspberrypi-builder.sh](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.sh) as references.

Bools are passed into the environment (and thus to substituteAll) as the empty string when false, and the string `1` when true. I didn't know this before but I verified it manually.

The grub module does a crazy thing where it passes the config through an xml file, so that's not relevant here (look at how `get` is defined)
