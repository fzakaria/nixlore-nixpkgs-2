From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add zstd support for llvm 16
Date: Mon, 19 Jun 2023 01:18:12 +0000
Message-ID: <238266.rc1233430856@nixpkgs.nixlore.dev>
In-Reply-To: <238266.rc1233084187@nixpkgs.nixlore.dev>
References: <238266@nixpkgs.nixlore.dev> <238266.rc1233084187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238266#discussion_r1233430856
X-GitHub-Login: RaitoBezarius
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

Feature gate is useful to control closure sizes and sometimes when something make a special variant incompatible, e.g. static builds, musl builds, cross compilation, etc.
