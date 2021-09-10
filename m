From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_12: fix cross-compilation
Date: Fri, 10 Sep 2021 20:29:18 +0000
Message-ID: <136923.rc706452426@nixpkgs.nixlore.dev>
In-Reply-To: <136923.rc703055877@nixpkgs.nixlore.dev>
References: <136923@nixpkgs.nixlore.dev> <136923.rc703055877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136923#discussion_r706452426
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/llvm/default.nix b/pkgs/development/compilers/llvm/12/llvm/default.nix
> @@ -54,7 +54,8 @@ in stdenv.mkDerivation (rec {
>    buildInputs = [ libxml2 libffi ]
>      ++ optional enablePFM libpfm; # exegesis
>  
> -  propagatedBuildInputs = [ ncurses zlib ];
> +  propagatedBuildInputs = optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ ncurses ]

Ah ok, nvm then
