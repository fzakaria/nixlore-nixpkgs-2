From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Tue, 08 Dec 2020 11:39:22 +0000
Message-ID: <105777.rc538267391@nixpkgs.nixlore.dev>
In-Reply-To: <105777.rc537806791@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev> <105777.rc537806791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#discussion_r538267391
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -299,13 +299,15 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.platform kernelPatches
>    enableParallelBuilding = true;
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
> -  nativeBuildInputs = [ perl bc nettools openssl rsync gmp libmpc mpfr ]
> +  nativeBuildInputs = [ perl bc nettools openssl rsync gmp libmpc mpfr buildPackages.gawk ]

I've applied your change, but do I need to specify it on the top of the file as a parameter then?
