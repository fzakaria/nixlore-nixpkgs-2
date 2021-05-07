From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Fri, 07 May 2021 02:00:41 +0000
Message-ID: <112677.rc627873562@nixpkgs.nixlore.dev>
In-Reply-To: <112677.rc623648577@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev> <112677.rc623648577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#discussion_r627873562
X-GitHub-Login: samueldr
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

Do we? When new files gets added here, this `rm` invocation would fail. It will most likely happen whenever a new Raspberry Pi 4 or 5 board gets released.
