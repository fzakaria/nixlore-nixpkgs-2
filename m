From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aarch64 darwin eval
Date: Wed, 02 Jun 2021 03:08:25 +0000
Message-ID: <125184.rc643619822@nixpkgs.nixlore.dev>
In-Reply-To: <125184.patch.9e6417f2a4e0@nixpkgs.nixlore.dev>
References: <125184@nixpkgs.nixlore.dev> <125184.patch.9e6417f2a4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184#discussion_r643619822
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
> @@ -72,12 +72,27 @@ let
> [...]
> +    clang-polly-unwrapped = callPackage ./clang {
> +      inherit llvm_meta;
> +      inherit clang-tools-extra_src;
> +      libllvm = tools.libllvm-polly;
> +      enablePolly = true;
> +    };
> +
>      # disabled until recommonmark supports sphinx 3

Comment no longer matches contents. Looks like upstream no longer requires recommonmark for building manpages ([D83161](https://reviews.llvm.org/D83161)), so we should remove it from `llvm/default.nix`. `llvm-manpages` builds for me :+1:
