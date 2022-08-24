From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: build builtins on darwin
Date: Wed, 24 Aug 2022 10:54:50 +0000
Message-ID: <186575.rc953648357@nixpkgs.nixlore.dev>
In-Reply-To: <186575.rc946781918@nixpkgs.nixlore.dev>
References: <186575@nixpkgs.nixlore.dev> <186575.rc946781918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186575#discussion_r953648357
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/compiler-rt/default.nix b/pkgs/development/compilers/llvm/git/compiler-rt/default.nix
> @@ -72,8 +73,12 @@ stdenv.mkDerivation {
> [...]
> -  ] # Prevent a compilation error on darwin
> -    ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin-targetconditionals.patch
> +  ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      ../../common/compiler-rt/darwin-plistbuddy-workaround.patch
> +      # Prevent a compilation error on darwin
> +      ./darwin-targetconditionals.patch
> +    ]

I rebased and made the patches non-optional. Verified v11, v12, v13, v14 on `aarch64-darwin` (with stdenv rebuild), and verified git at least evaluates. Also did a build of v11 on `x86_64-linux`.
