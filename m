From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Mon, 11 Apr 2022 18:21:17 +0000
Message-ID: <168213.rc847614240@nixpkgs.nixlore.dev>
In-Reply-To: <168213.rc847207970@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev> <168213.rc847207970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#discussion_r847614240
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> @@ -12,7 +12,8 @@ assert stdenv.targetPlatform == stdenv.hostPlatform;
>  let
>    useLLVM = !stdenv.targetPlatform.isx86;
>  
> -  useNcurses6 = stdenv.hostPlatform.system == "x86_64-linux";
> +  useNcurses6 = stdenv.hostPlatform.system == "x86_64-linux"
> +                || stdenv.hostPlatform.isPower64;

Yes, the library used does not depend on on the architecture, but that doesn't mean we can freely choose it! It depends on what version of the library the bindist was linked against before it was released, so it needs to be checked *per bindist* and an assumption based on CPU family won't give you a correct result. (I checked and Fedora 29 which this bindist was built using used to ship ncurses 6.)
