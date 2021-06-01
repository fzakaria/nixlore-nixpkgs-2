From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treesitter: include CXX headers compiling with clang Darwin
Date: Tue, 01 Jun 2021 16:12:10 +0000
Message-ID: <125100.rc643249484@nixpkgs.nixlore.dev>
In-Reply-To: <125100.patch.99b351b4bde2@nixpkgs.nixlore.dev>
References: <125100@nixpkgs.nixlore.dev> <125100.patch.99b351b4bde2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125100#discussion_r643249484
X-GitHub-Login: risicle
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

Does this also need to be darwin-only? I don't see how `libcxx` would get injected into the package in the non-darwin case.
