From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Mon, 02 Jan 2023 21:06:44 +0000
Message-ID: <208793.rc1060188785@nixpkgs.nixlore.dev>
In-Reply-To: <208793.rc1060180703@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev> <208793.rc1060180703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#discussion_r1060188785
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
> @@ -47,6 +47,16 @@ deployAndroidPackage {
>        ]} \
>        --set QT_XKB_CONFIG_ROOT ${pkgs.xkeyboard_config}/share/X11/xkb \
>        --set QTCOMPOSE ${pkgs.xorg.libX11.out}/share/X11/locale
> +
> +    mkdir -p $out/bin
> +    cd $out/bin
> +    find $out/libexec/android-sdk/emulator -type f -executable -mindepth 1 -maxdepth 1 | while read i

Fixed on [41acb57](https://github.com/NixOS/nixpkgs/pull/208793/commits/41acb572e21fd2d1776a0e148d059a2188d68dad)
