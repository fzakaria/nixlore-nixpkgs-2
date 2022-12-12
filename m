From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indilib pkg, added support for aarm64, added snick as maintainer
Date: Mon, 12 Dec 2022 17:56:16 +0000
Message-ID: <202581.rc1046186004@nixpkgs.nixlore.dev>
In-Reply-To: <202581.patch.5c97adb328d4@nixpkgs.nixlore.dev>
References: <202581@nixpkgs.nixlore.dev> <202581.patch.5c97adb328d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202581#discussion_r1046186004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
> @@ -51,6 +69,11 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> +  preFixup = ''
> +    # fix missing libudev
> +    ln -s ${lib.getLib systemd}/lib/libudev.so.1 $out/lib/libudev.so.1
> +  '';

This should probably be fixed with patchelf. Also this likely creates conflicts when combined in one environment.
