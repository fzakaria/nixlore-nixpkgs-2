From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] Backport of displaylink 5.4.0
Date: Thu, 29 Apr 2021 16:47:08 +0000
Message-ID: <121176.rc623223976@nixpkgs.nixlore.dev>
In-Reply-To: <121176.rc623221405@nixpkgs.nixlore.dev>
References: <121176@nixpkgs.nixlore.dev> <121176.rc623221405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121176#discussion_r623223976
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux;
>      license = with licenses; [ lgpl21 gpl2 ];
>      homepage = "https://www.displaylink.com/";
> -    broken = with kernel; kernelOlder "5" || stdenv.isAarch64;
> +    broken = versionOlder kernel.version "4.19" || stdenv.isAarch64;

The number of people that I have found that run DisplayLink/evdi on NixOS can be counted on one hand :) I think that would be too much effort. :)
