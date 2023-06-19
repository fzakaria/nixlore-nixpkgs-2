From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add zstd support for llvm 16
Date: Mon, 19 Jun 2023 01:11:42 +0000
Message-ID: <238266.rc1233427706@nixpkgs.nixlore.dev>
In-Reply-To: <238266.rc1233084187@nixpkgs.nixlore.dev>
References: <238266@nixpkgs.nixlore.dev> <238266.rc1233084187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238266#discussion_r1233427706
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/llvm/default.nix b/pkgs/development/compilers/llvm/16/llvm/default.nix
> @@ -96,7 +97,7 @@ in
>    buildInputs = [ libxml2 libffi ]
>      ++ optional enablePFM libpfm; # exegesis
>  
> -  propagatedBuildInputs = [ ncurses zlib ];
> +  propagatedBuildInputs = [ ncurses zlib zstd ];

> Can we gate this on an `enableZstd` input to the package (defaulted to `true)?

I'm a little confused here.

- Why we need a feature gate here? It seems that no zstd support brings no benefits from my perspective?

- I know nothing about tests in nixpkgs. Maybe I need some help about the tests.
