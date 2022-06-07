From: "mehmooda" <mehmooda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 18:47:08 +0000
Message-ID: <176694.rc891595665@nixpkgs.nixlore.dev>
In-Reply-To: <176694.rc891347694@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.rc891347694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891595665
X-GitHub-Login: mehmooda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -105,6 +106,24 @@ in stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +
> +  # if we already have a rust compiler for build just compile the target std library and reuse compiler
> +  buildPhase = if fastCross then "
> +    python ./x.py --stage=0 build library/std
> +  " else null;
> +

I'd be happy to have a clean up for staging or a note to cleanup on the next package update
