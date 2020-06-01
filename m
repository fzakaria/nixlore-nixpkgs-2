From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_13: fix julia_13 missing Lib of lapack.
Date: Mon, 01 Jun 2020 20:59:16 +0000
Message-ID: <89270.rc433486702@nixpkgs.nixlore.dev>
In-Reply-To: <89270.patch.ce5d2286770b@nixpkgs.nixlore.dev>
References: <89270@nixpkgs.nixlore.dev> <89270.patch.ce5d2286770b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89270#discussion_r433486702
X-GitHub-Login: drewrisinger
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

From your [hydra log](http://221.4.35.244:8300/build/6/nixlog/24), it looks like this line just disables all tests. If that's what you want to do, you should change this to ``doCheck = false``, vs obfuscating this by setting ``checkTarget = ""``.
I'm not comfortable approving anything that disables ALL tests, especially for something as big as a programming language.
