From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Wed, 29 May 2024 18:56:38 +0000
Message-ID: <191698.rc1619345629@nixpkgs.nixlore.dev>
In-Reply-To: <191698.rc1616710354@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev> <191698.rc1616710354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1619345629
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/default.nix b/pkgs/development/compilers/llvm/common/clang-tools/default.nix
> @@ -1,17 +1,22 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  unwrapped = clang-unwrapped;
>  
>    pname = "clang-tools";
> -  version = lib.getVersion unwrapped;
> +  version = lib.getVersion clang-unwrapped;

My apologies, I missed that the `$out/bin` symlinks are produced from `clang-unwrapped` and not `clang`/`libcxxClang`.

Please disregard the above; getting `version` from `clang-unwrapped` seems like the sensible thing to do.
