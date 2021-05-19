From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [ZHF] linuxPackages.dpdk: 20.05 -> 21.02, fix build
Date: Wed, 19 May 2021 15:38:01 +0000
Message-ID: <123605.rc635361978@nixpkgs.nixlore.dev>
In-Reply-To: <123605.rc635110967@nixpkgs.nixlore.dev>
References: <123605@nixpkgs.nixlore.dev> <123605.rc635110967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123605#discussion_r635361978
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
> @@ -71,5 +75,6 @@ in stdenv.mkDerivation rec {
>      license = with licenses; [ lgpl21 gpl2 bsd2 ];
>      platforms =  platforms.linux;
>      maintainers = with maintainers; [ magenbluten orivej ];
> +    broken = stdenv.isAarch64; # only supports armv8

To clarify: aarch64 is armv8, so I don't think the comment is correct.
