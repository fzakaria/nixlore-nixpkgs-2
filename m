From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysbench: avoid using flags specific to the build machine
Date: Fri, 16 Apr 2021 15:58:11 +0000
Message-ID: <119463.rc614953397@nixpkgs.nixlore.dev>
In-Reply-To: <119463.rc613596813@nixpkgs.nixlore.dev>
References: <119463@nixpkgs.nixlore.dev> <119463.rc613596813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119463#discussion_r614953397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
> @@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1sanvl2a52ff4shj62nw395zzgdgywplqvwip74ky8q7s6qjf5qy";
>    };
>  
> +  configureFlags = [ "--with-gcc-arch=unknown" ];

With AVX I think https://github.com/NixOS/nixpkgs/blob/f0efbe21f9ae1e17d1aca922708f1bdef605039d/lib/systems/architectures.nix#L100
