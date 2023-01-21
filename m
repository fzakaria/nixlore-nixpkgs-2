From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.39 -> 2.40
Date: Sat, 21 Jan 2023 06:27:14 +0000
Message-ID: <211126.rc1083251541@nixpkgs.nixlore.dev>
In-Reply-To: <211126.patch.8f947e417ff6@nixpkgs.nixlore.dev>
References: <211126@nixpkgs.nixlore.dev> <211126.patch.8f947e417ff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211126#discussion_r1083251541
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
> @@ -5,6 +5,7 @@
>  , cmake
>  , python3
>  , libffi
> +, enableGoldPlugin ? (!stdenv.isDarwin && !stdenv.targetPlatform.isWasi)

The LLVM changes could go in a separate PR to master with a quick merge if you wanted.  They don't appear to depend on binutils 2.40 or cause any Hydra rebuilds.  Or keep them in this PR; whichever you prefer.
