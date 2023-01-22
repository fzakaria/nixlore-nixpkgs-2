From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtxclient, nheko: fix build on aarch64-linux
Date: Sun, 22 Jan 2023 08:15:33 +0000
Message-ID: <212051.rc1083409358@nixpkgs.nixlore.dev>
In-Reply-To: <212051.rc1083408710@nixpkgs.nixlore.dev>
References: <212051@nixpkgs.nixlore.dev> <212051.rc1083408710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212051#discussion_r1083409358
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22021,7 +22021,9 @@ with pkgs;
>  
>    mtpfs = callPackage ../tools/filesystems/mtpfs { };
>  
> -  mtxclient = callPackage ../development/libraries/mtxclient { };
> +  mtxclient = callPackage ../development/libraries/mtxclient {
> +    stdenv = if stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU then gcc11Stdenv else stdenv;

Done.
