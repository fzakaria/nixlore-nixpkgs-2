From: "hurricanehrndz" <hurricanehrndz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treesitter: include CXX headers compiling with clang Darwin
Date: Wed, 02 Jun 2021 01:13:56 +0000
Message-ID: <125100.rc643583839@nixpkgs.nixlore.dev>
In-Reply-To: <125100.rc643249484@nixpkgs.nixlore.dev>
References: <125100@nixpkgs.nixlore.dev> <125100.rc643249484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125100#discussion_r643583839
X-GitHub-Login: hurricanehrndz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -27,10 +29,12 @@ stdenv.mkDerivation {
> [...]
>    ;
>  
> +  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
>    buildInputs = [ tree-sitter ];
>  
>    dontUnpack = true;
>    configurePhase = ":";
> +  buildFlags = [ "USE_LIBCXX=1" ];

It has been updated
