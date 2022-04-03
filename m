From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b43Firmware: support cross compile
Date: Sun, 03 Apr 2022 19:13:21 +0000
Message-ID: <167059.rc841265108@nixpkgs.nixlore.dev>
In-Reply-To: <167059.rc841263689@nixpkgs.nixlore.dev>
References: <167059@nixpkgs.nixlore.dev> <167059.rc841263689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167059#discussion_r841265108
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/b43-firmware-cutter/default.nix b/pkgs/os-specific/linux/firmware/b43-firmware-cutter/default.nix
> @@ -11,7 +11,11 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./no-root-install.patch ];
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +    "CC=${stdenv.hostPlatform.config}-cc"

Updated to use targetPrefix! Thanks.
