From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Tue, 10 Aug 2021 13:11:06 +0000
Message-ID: <133258.rc686002057@nixpkgs.nixlore.dev>
In-Reply-To: <133258.rc685909476@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev> <133258.rc685909476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#discussion_r686002057
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -48,29 +50,54 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  postBuild = ''
> -    # build the fortran interface file
> -    cd export/fortran
> -    make libint_f.o ENABLE_FORTRAN=yes
> -    cd ../..
> +  configurePhase = ''

Couldn't find a way to do it without. https://github.com/NixOS/nixpkgs/pull/133258#discussion_r685996977
