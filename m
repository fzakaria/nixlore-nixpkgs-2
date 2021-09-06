From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_12: fix cross-compilation
Date: Mon, 06 Sep 2021 19:53:36 +0000
Message-ID: <136923.rc703055877@nixpkgs.nixlore.dev>
In-Reply-To: <136923.patch.f3534b7b2d9a@nixpkgs.nixlore.dev>
References: <136923@nixpkgs.nixlore.dev> <136923.patch.f3534b7b2d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136923#discussion_r703055877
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

```suggestion
  propagatedBuildInputs = optionals (stdenv.buildPlatform.isCompatible stdenv.hostPlatform) [ ncurses ]
```

Haven't checked, but I think we can keep ncurses for sets like pkgsStatic.llvm_12 and pkgsCross.gnu32 where we can still run the host's llvm-config on the build system.
