From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide (darwin): fix or enable darwin build for many packages (6)
Date: Wed, 17 Mar 2021 17:38:04 +0000
Message-ID: <116600.rc596245186@nixpkgs.nixlore.dev>
In-Reply-To: <116600.patch.e3e709045945@nixpkgs.nixlore.dev>
References: <116600@nixpkgs.nixlore.dev> <116600.patch.e3e709045945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116600#discussion_r596245186
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/dejsonlz4/default.nix b/pkgs/tools/compression/dejsonlz4/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>      };
>  
>      buildPhase = ''
> -      gcc -Wall -o dejsonlz4 src/dejsonlz4.c src/lz4.c
> +      ${stdenv.cc.targetPrefix}cc -o dejsonlz4 src/dejsonlz4.c src/lz4.c

I'm curious what the difference to `$CC` is in this case.
