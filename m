From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 00:30:36 +0000
Message-ID: <258614.rc1418157474@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418157474
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxx/default.nix b/pkgs/development/compilers/llvm/17/libcxx/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ cmake ninja python3 ]
> +    ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
> +
> +  buildInputs =
> +    lib.optionals (!headersOnly) [ cxxabi ]
> +    ++ lib.optionals (stdenv.hostPlatform.useLLVM or false) [ libunwind ];

https://github.com/NixOS/nixpkgs/pull/263876/commits/485ae91fbf4242fd09255a0719c216117c2d6230 needs to be applied.
