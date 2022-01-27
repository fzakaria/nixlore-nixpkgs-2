From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: add desktop icon
Date: Thu, 27 Jan 2022 21:59:42 +0000
Message-ID: <156285.rc794032830@nixpkgs.nixlore.dev>
In-Reply-To: <156285.rc792287658@nixpkgs.nixlore.dev>
References: <156285@nixpkgs.nixlore.dev> <156285.rc792287658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156285#discussion_r794032830
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -26,6 +26,10 @@ mkDerivation rec {
>      mkdir -p $out/etc/udev/rules.d
>      cp 60-openrgb.rules $out/etc/udev/rules.d
>  
> +    mkdir -p "$out/share"/{applications,icons/hicolor/128x128/apps}
> +    install qt/OpenRGB.desktop "$out/share/applications/"
> +    install qt/OpenRGB.png "$out/share/icons/hicolor/128x128/apps"
> +

This is quite neat, thanks! I got rid of the `mkdir` part in favor of the nicer `install` syntax.

Regarding the `Exec` part, it simply runs `openrgb` from the environment path instead of having an absolute path. From what I understand, this is useful for users building their own derivations as it does not reference a specific package in the store. But feel free to correct me if this is not the case.
