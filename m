From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Wed, 28 Apr 2021 22:05:04 +0000
Message-ID: <111487.rc622597323@nixpkgs.nixlore.dev>
In-Reply-To: <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.patch.7869d1654517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r622597323
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/clang/default.nix b/pkgs/development/compilers/llvm/11/clang/default.nix
> @@ -19,26 +20,31 @@ let
> [...]
>  
> -    nativeBuildInputs = [ cmake python3 lld ]
> +    nativeBuildInputs = [ cmake python3 ]
>        ++ lib.optional enableManpages python3.pkgs.sphinx
>        ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
>  
> -    buildInputs = [ libxml2 llvm ];
> +    buildInputs = [ libxml2 llvm.dev lld ];

Would this be `lld.dev`?
