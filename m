From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boehmgc: 8.0.4 -> 8.0.6
Date: Thu, 07 Oct 2021 13:16:54 +0000
Message-ID: <140800.rc724170007@nixpkgs.nixlore.dev>
In-Reply-To: <140800.rc723855623@nixpkgs.nixlore.dev>
References: <140800@nixpkgs.nixlore.dev> <140800.rc723855623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140800#discussion_r724170007
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -22,8 +22,7 @@ stdenv.mkDerivation rec {
>      export NIX_CFLAGS_COMPILE+=" -D_GNU_SOURCE -DUSE_MMAP -DHAVE_DL_ITERATE_PHDR"
>    '';
>  
> -  patches = # https://github.com/ivmai/bdwgc/pull/208
> -    lib.optional stdenv.hostPlatform.isRiscV ./riscv.patch

`boehmgc_766` (`pkgs/top-level/all-packages.nix`) is only defined but not used in Nixpkgs, so dropping it will not affect any package _in Nixpkgs_. It was introduced for the `asymptote` package which has moved on to the regular `boehmgc` attribute. There's a slim chance that some user depends on it, but it would be unrealistic to expect us to maintain the attribute indefinitely. Let's remove 7.6.6.
