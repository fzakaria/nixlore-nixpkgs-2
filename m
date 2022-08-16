From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: build builtins on darwin
Date: Tue, 16 Aug 2022 13:31:17 +0000
Message-ID: <186575.rc946781918@nixpkgs.nixlore.dev>
In-Reply-To: <186575.patch.fb91bfc380df@nixpkgs.nixlore.dev>
References: <186575@nixpkgs.nixlore.dev> <186575.patch.fb91bfc380df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186575#discussion_r946781918
X-GitHub-Login: SuperSandro2000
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

Can we make this unconditional?
