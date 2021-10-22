From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Fri, 22 Oct 2021 17:11:40 +0000
Message-ID: <126411.rc734714077@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.0aaca4b75d83@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.0aaca4b75d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r734714077
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -13,27 +15,22 @@ if isPyPy then null else buildPythonPackage rec {
> [...]
>  
>    # The tests use -Werror but with python3.6 clang detects some unreachable code.
>    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang
> -    "-Wno-unused-command-line-argument -Wno-unreachable-code";
> +    "-Wno-unused-command-line-argument -Wno-unreachable-code -Wno-c++11-narrowing";
>  
> -  doCheck = !stdenv.hostPlatform.isMusl && !stdenv.isDarwin; # TODO: Investigate
> +  doCheck = !stdenv.hostPlatform.isMusl;

Excellent!
