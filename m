From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_15: fix build!=(host==target) cross compilation
Date: Mon, 17 Apr 2023 06:22:00 +0000
Message-ID: <226551.rc1168230715@nixpkgs.nixlore.dev>
In-Reply-To: <226551.patch.77c704adf2cc@nixpkgs.nixlore.dev>
References: <226551@nixpkgs.nixlore.dev> <226551.patch.77c704adf2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226551#discussion_r1168230715
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/clang/default.nix b/pkgs/development/compilers/llvm/15/clang/default.nix
> @@ -60,6 +62,10 @@ let
>  
>      outputs = [ "out" "lib" "dev" "python" ];
>  
> +    env = lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
> +      NIX_CFLAGS_COMPILE = "-Wno-maybe-uninitialized";
> +    };

It'd be nice to narrow this to the `gcc` versions that trigger the error but not worth revisiting if you don't have that information handy.

Could you leave a note mentioning what you said in your comment (lint triggers under recent gcc for cross builds only) so that we know to revisit this when updating LLVM?
