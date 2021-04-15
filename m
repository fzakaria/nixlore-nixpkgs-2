From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysbench: avoid using flags specific to the build machine
Date: Thu, 15 Apr 2021 22:18:11 +0000
Message-ID: <119463.rc614425410@nixpkgs.nixlore.dev>
In-Reply-To: <119463.rc614242666@nixpkgs.nixlore.dev>
References: <119463@nixpkgs.nixlore.dev> <119463.rc614242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119463#discussion_r614425410
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
> @@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1sanvl2a52ff4shj62nw395zzgdgywplqvwip74ky8q7s6qjf5qy";
>    };
>  
> +  configureFlags = [ "--with-gcc-arch=unknown" ];

And now this leaves me wondering, there're quite a bunch of packages using `hostPlatform.avx*Support`/`hostPlatform.platform.gcc.arch` and more like that, where I think they should be inspecting the target platform (or nothing at all).
