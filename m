From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add zstd support for llvm 16
Date: Sat, 17 Jun 2023 15:53:20 +0000
Message-ID: <238266.rc1233084187@nixpkgs.nixlore.dev>
In-Reply-To: <238266.r1484846591@nixpkgs.nixlore.dev>
References: <238266@nixpkgs.nixlore.dev> <238266.r1484846591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238266#discussion_r1233084187
X-GitHub-Login: rrbutani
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

Can we gate this on an `enableZstd` input to the package (defaulted to `true)?
