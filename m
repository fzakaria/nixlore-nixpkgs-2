From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-lineup: mark broken
Date: Sat, 01 Oct 2022 22:48:22 +0000
Message-ID: <193787.rc985153226@nixpkgs.nixlore.dev>
In-Reply-To: <193787.rc985145519@nixpkgs.nixlore.dev>
References: <193787@nixpkgs.nixlore.dev> <193787.rc985145519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193787#discussion_r985153226
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31395,7 +31395,10 @@ with pkgs;
>  
>    socialscan = with python3.pkgs; toPythonApplication socialscan;
>  
> -  sonic-lineup = libsForQt5.callPackage ../applications/audio/sonic-lineup { stdenv = gcc10StdenvCompat; };
> +  sonic-lineup = libsForQt5.callPackage ../applications/audio/sonic-lineup {
> +    bzip2 = bzip2_1_1;
> +    stdenv = gcc10StdenvCompat;

If I comment that, error becomes:

> match/src/FullDTW.h:86:17: error: 'size_t' was not declared in this scope; did you mean 'std::size_t'?
