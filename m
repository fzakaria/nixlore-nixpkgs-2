From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 00:29:45 +0000
Message-ID: <258614.rc1418157040@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418157040
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxxabi/default.nix b/pkgs/development/compilers/llvm/17/libcxxabi/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +  sourceRoot = "${src.name}/runtimes";
> +
> +  outputs = [ "out" "dev" ];
> +
> +  postUnpack = lib.optionalString stdenv.isDarwin ''
> +    export TRIPLE=x86_64-apple-darwin
> +  '' + lib.optionalString stdenv.hostPlatform.isWasm ''

https://github.com/NixOS/nixpkgs/pull/263876/commits/9b77925762541cb8b8b217c08b41c698771d3e2f needs to be applied.
