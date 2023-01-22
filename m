From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtxclient, nheko: fix build on aarch64-linux
Date: Sun, 22 Jan 2023 20:13:55 +0000
Message-ID: <212051.rc1083537192@nixpkgs.nixlore.dev>
In-Reply-To: <212051.patch.a10858477fb9@nixpkgs.nixlore.dev>
References: <212051@nixpkgs.nixlore.dev> <212051.patch.a10858477fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212051#discussion_r1083537192
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31543,7 +31546,10 @@ with pkgs;
>  
>    ngt = callPackage ../development/libraries/ngt { };
>  
> -  nheko = libsForQt5.callPackage ../applications/networking/instant-messengers/nheko { };
> +  nheko = libsForQt5.callPackage ../applications/networking/instant-messengers/nheko {
> +    # https://github.com/NixOS/nixpkgs/issues/201254
> +    stdenv = if stdenv.isLinux && stdenv.isAarch64 && stdenv.cc.isGNU then gcc11Stdenv else stdenv;

I hope somebody remembers to remove this after Arm is upgraded to gcc11 but before nixpkgs upgrades to gcc12.  Otherwise, rebuild city...
