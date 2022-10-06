From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-common: Fix locking from menu
Date: Thu, 06 Oct 2022 13:09:05 +0000
Message-ID: <194687.rc989028411@nixpkgs.nixlore.dev>
In-Reply-To: <194687.rc988901466@nixpkgs.nixlore.dev>
References: <194687@nixpkgs.nixlore.dev> <194687.rc988901466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194687#discussion_r989028411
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

Okay it looks like we cannot use the package, otherwise it will result in an infinite recursion. :disappointed:
