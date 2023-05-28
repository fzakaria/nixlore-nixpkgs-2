From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.doubles: add missing MIPS linux doubles
Date: Sun, 28 May 2023 22:28:12 +0000
Message-ID: <232885.rc1208675721@nixpkgs.nixlore.dev>
In-Reply-To: <232885.r1448464834@nixpkgs.nixlore.dev>
References: <232885@nixpkgs.nixlore.dev> <232885.r1448464834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232885#discussion_r1208675721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -268,5 +268,7 @@ stdenv.mkDerivation ({
>  
>      maintainers = with maintainers; [ eelco ma27 ];
>      platforms = platforms.linux;
> +
> +    broken = stdenv.hostPlatform.parsed.cpu.name == "mipsel";

Glibc doesn't build on 32-bit little-endian mips anymore?

I swear I checked that stdenv bootstrapped on mipsel when I wrote efb35dff8a38ea5277fa29aecc5920de2c022714...

(dealing with extremely painful internet for the next week so I cannot easily check this myself at the moment)
