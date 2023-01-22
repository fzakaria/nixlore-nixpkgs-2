From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtxclient, nheko: fix build on aarch64-linux
Date: Sun, 22 Jan 2023 10:46:32 +0000
Message-ID: <212051.rc1083429555@nixpkgs.nixlore.dev>
In-Reply-To: <212051.rc1083429287@nixpkgs.nixlore.dev>
References: <212051@nixpkgs.nixlore.dev> <212051.rc1083429287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212051#discussion_r1083429555
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22021,7 +22021,10 @@ with pkgs;
>  
>    mtpfs = callPackage ../tools/filesystems/mtpfs { };
>  
> -  mtxclient = callPackage ../development/libraries/mtxclient { };
> +  mtxclient = callPackage ../development/libraries/mtxclient {
> +    # https://github.com/NixOS/nixpkgs/issues/201254
> +    stdenv = if stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU then gcc11Stdenv else stdenv;

Any new enough gcc should work, but as we are using gcc 11 on all other platforms, i think it's a safe option to stick with it.
