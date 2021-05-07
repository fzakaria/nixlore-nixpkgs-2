From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Fri, 07 May 2021 02:03:08 +0000
Message-ID: <112677.rc627874243@nixpkgs.nixlore.dev>
In-Reply-To: <112677.rc623648577@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev> <112677.rc623648577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#discussion_r627874243
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh b/nixos/modules/system/boot/loader/raspberrypi/uboot-builder.sh
> @@ -12,7 +12,8 @@ done
>  copyForced() {
>      local src="$1"
>      local dst="$2"
> -    cp $src $dst.tmp
> +    cp -r $src $dst.tmp
> +    rm -rf $dst

In fact, this PR adds (newly) copying the `overlays/` dir in all cases (maybe worth considering on its own), so if I'm reading right, a `-f` would in fact fail for most people likely.
