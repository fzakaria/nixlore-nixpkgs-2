From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 11:47:47 +0000
Message-ID: <105026.rc530973746@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530973746
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/clang/default.nix b/pkgs/development/compilers/llvm/10/clang/default.nix
> @@ -18,7 +19,7 @@ let
>        mv clang-tools-extra-* $sourceRoot/tools/extra
>      '';
>  
> -    nativeBuildInputs = [ cmake python3 lld ]
> +    nativeBuildInputs = [ cmake python3 buildPackages.llvmPackages_10.lld ]

I pulled the cross compilation changes for clang out as https://github.com/NixOS/nixpkgs/pull/100574. This PR is now the motivation for that one.
