From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpg-error: Fix cross build
Date: Sat, 20 Jun 2020 08:16:19 +0000
Message-ID: <91139.rc443112432@nixpkgs.nixlore.dev>
In-Reply-To: <91139.rc443089737@nixpkgs.nixlore.dev>
References: <91139@nixpkgs.nixlore.dev> <91139.rc443089737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91139#discussion_r443112432
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpg-error/default.nix b/pkgs/development/libraries/libgpg-error/default.nix
> @@ -34,6 +34,16 @@ in stdenv.mkDerivation (rec {
> [...]
>      ln -s src/syscfg/lock-obj-pub.arm-unknown-linux-gnueabi.h src/syscfg/lock-obj-pub.linux-musleabihf.h
> +  ''
> +  # This file was accidentally excluded from the sdist until
> +  # 013720333c6ec1d38791689bc49ba039d98e16b3, post release.
> +  # TODO make unconditional next mass rebuild
> +  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    cp ${fetchurl {
> +      url = "https://raw.githubusercontent.com/gpg/libgpg-error/50e62b36ea01ed25d12c443088b85d4f41a2b3e1/src/gen-lock-obj.sh";

Thanks, appreciated :-)
