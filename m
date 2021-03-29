From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Mon, 29 Mar 2021 02:10:59 +0000
Message-ID: <117881.rc602976539@nixpkgs.nixlore.dev>
In-Reply-To: <117881.rc602938319@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev> <117881.rc602938319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r602976539
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/stable.nix b/pkgs/development/compilers/julia/stable.nix
> @@ -129,6 +123,8 @@ stdenv.mkDerivation rec {
>      export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}
>    '';
>  
> +  enableParallelBuilding = true;

@7c6f434c is correct here, you have to force parallel builds like this as Julia uses GNU Make that then passes on the desire to use parallel builds when building (a subset of) its dependencies that uses CMake. Happy if there is another way to declare it, but removing it will lead to non-parallel builds as noted in the commit that re-introduced `enableParallelBuilding = true`.
