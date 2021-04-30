From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Fri, 30 Apr 2021 06:48:07 +0000
Message-ID: <112677.rc623648577@nixpkgs.nixlore.dev>
In-Reply-To: <112677.patch.d2fd0025cc28@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev> <112677.patch.d2fd0025cc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#discussion_r623648577
X-GitHub-Login: SuperSandro2000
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

```suggestion
    rm -r $dst
```

we want to know when the file is missing.
