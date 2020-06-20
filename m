From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpg-error: Fix cross build
Date: Sat, 20 Jun 2020 02:06:27 +0000
Message-ID: <91139.rc443092361@nixpkgs.nixlore.dev>
In-Reply-To: <91139.rc443089737@nixpkgs.nixlore.dev>
References: <91139@nixpkgs.nixlore.dev> <91139.rc443089737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91139#discussion_r443092361
X-GitHub-Login: Ericson2314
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

Yeah upstream link is https://dev.gnupg.org/source/libgpg-error/browse/master/src/gpg-error-config-test.sh.in;50e62b36ea01ed25d12c443088b85d4f41a2b3e1, but when you got to get the raw link phabricator gives something lousy-looking that doesn't contain the commit hash. That just sounds to me like something that's going to rot.
