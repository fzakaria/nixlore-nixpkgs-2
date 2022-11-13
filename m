From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bobcat: Fix build on aarch64-linux
Date: Sun, 13 Nov 2022 19:17:04 +0000
Message-ID: <201003.rc1020950781@nixpkgs.nixlore.dev>
In-Reply-To: <201003.rc1020936163@nixpkgs.nixlore.dev>
References: <201003@nixpkgs.nixlore.dev> <201003.rc1020936163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201003#discussion_r1020950781
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bobcat/default.nix b/pkgs/development/libraries/bobcat/default.nix
> @@ -26,7 +26,10 @@ stdenv.mkDerivation rec {
>      patchShebangs .
>    '';
>  
> -  buildPhase = ''
> +  buildPhase = lib.optionalString (with stdenv.targetPlatform; isAarch64 && isLinux) ''
> +    # have to link to static gcc lib on aarch64-linux explicitly
> +    NIX_LDFLAGS="$NIX_LDFLAGS -lgcc"
> +  '' + ''

TIL. Thanks!
