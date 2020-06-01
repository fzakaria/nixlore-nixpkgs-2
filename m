From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_13: fix julia_13 missing Lib of lapack.
Date: Mon, 01 Jun 2020 21:07:13 +0000
Message-ID: <89270.rc433490718@nixpkgs.nixlore.dev>
In-Reply-To: <89270.rc433486702@nixpkgs.nixlore.dev>
References: <89270@nixpkgs.nixlore.dev> <89270.rc433486702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89270#discussion_r433490718
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.3.nix b/pkgs/development/compilers/julia/1.3.nix
> @@ -114,13 +114,13 @@ stdenv.mkDerivation rec {
> [...]
> +    openspecfun pcre2 lapack
>    ];
>  
>    enableParallelBuilding = true;
>  
>    doCheck = !stdenv.isDarwin;
> -  checkTarget = "testall";
> +  checkTarget = "";

thanks told me the reason. I will reset hard to HEAD~1. Only adding dependence in this PR.
