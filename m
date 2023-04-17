From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_15: fix build!=(host==target) cross compilation
Date: Mon, 17 Apr 2023 06:40:24 +0000
Message-ID: <226551.rc1168244090@nixpkgs.nixlore.dev>
In-Reply-To: <226551.rc1168230715@nixpkgs.nixlore.dev>
References: <226551@nixpkgs.nixlore.dev> <226551.rc1168230715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226551#discussion_r1168244090
X-GitHub-Login: ghost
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

40f9e80d505f7d866bb6b2035832681a0ed2c3d8
