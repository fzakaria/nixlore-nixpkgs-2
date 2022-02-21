From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod-blacklist-ubuntu: don't refer to grep/xargs
Date: Mon, 21 Feb 2022 18:40:17 +0000
Message-ID: <161258.rc811365035@nixpkgs.nixlore.dev>
In-Reply-To: <161258.patch.0100a7580176@nixpkgs.nixlore.dev>
References: <161258@nixpkgs.nixlore.dev> <161258.patch.0100a7580176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161258#discussion_r811365035
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod-blacklist-ubuntu/default.nix b/pkgs/os-specific/linux/kmod-blacklist-ubuntu/default.nix
> @@ -26,8 +26,8 @@ in stdenv.mkDerivation {
>        --replace /sbin/lsmod /run/booted-system/sw/bin/lsmod \
>        --replace /sbin/rmmod /run/booted-system/sw/bin/rmmod \
>        --replace /sbin/modprobe /run/booted-system/sw/bin/modprobe \
> -      --replace " grep " " ${gnugrep}/bin/grep " \
> -      --replace " xargs " " ${findutils}/bin/xargs "
> +      --replace " grep " " /run/booted-system/sw/bin/grep " \

Should also remove package args as these are no longer used?
