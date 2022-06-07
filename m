From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 15:00:39 +0000
Message-ID: <176694.rc891347694@nixpkgs.nixlore.dev>
In-Reply-To: <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891347694
X-GitHub-Login: SuperSandro2000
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

```suggestion

  # if we already have a rust compiler for build just compile the target std library and reuse compiler
  buildPhase = lib.optionalString fastCross "
    python x.py --stage=0 build library/std
  ";
```
