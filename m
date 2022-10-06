From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-common: Fix locking from menu
Date: Thu, 06 Oct 2022 11:48:31 +0000
Message-ID: <194687.rc988933123@nixpkgs.nixlore.dev>
In-Reply-To: <194687.rc988901466@nixpkgs.nixlore.dev>
References: <194687@nixpkgs.nixlore.dev> <194687.rc988901466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194687#discussion_r988933123
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
> @@ -153,6 +153,10 @@ stdenv.mkDerivation rec {
>      sed "s|\"upload-system-info\"|\"${xapp}/bin/upload-system-info\"|g" -i ./files/usr/share/cinnamon/cinnamon-settings/modules/cs_info.py
>  
>      sed "s|/usr/bin/cinnamon-control-center|${cinnamon-control-center}/bin/cinnamon-control-center|g" -i ./files/usr/bin/cinnamon-settings
> +
> +    sed "s|/usr/bin/cinnamon-screensaver-command|/run/current-system/sw/bin/cinnamon-screensaver-command|g" \

Actually I think both is okay :thinking: This package is the shell of the cinnamon desktop and cannot really be used in non-NixOS or without using the cinnamon module, and cinnamon-screensaver is added to `environment.systemPackages` in cinnamon module that cannot be removed even when added to `excludePackages`.

I decided to use `/run/current-system/sw` hoping that when cinnamon adds support for other screensaver as fallback and people want to use other screensaver, we can also make it possible to remove the cinnamon-screensaver so when the path no longer exist, cinnamon can correctly use ScreenSaverProxy as a fallback, although it seems like [ScreenSaverProxy](https://github.com/linuxmint/cinnamon/blob/5.4.0/js/misc/screenSaver.js#L26) does not support other screensaver currently :disappointed:
