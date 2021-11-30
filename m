From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cppe, python3Packages.cppe: fix build with clang
Date: Tue, 30 Nov 2021 17:47:03 +0000
Message-ID: <147935.rc759521248@nixpkgs.nixlore.dev>
In-Reply-To: <147935.rc759437379@nixpkgs.nixlore.dev>
References: <147935@nixpkgs.nixlore.dev> <147935.rc759437379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147935#discussion_r759521248
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppe/default.nix b/pkgs/development/python-modules/cppe/default.nix
> @@ -31,7 +33,12 @@ buildPythonPackage rec {
>  
>    dontUseCmakeConfigure = true;
>  
> -  buildInputs = [ pybind11 ];
> +  buildInputs = [ pybind11 ]
> +    ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
> +
> +  NIX_CFLAGS_LINK = lib.optional stdenv.cc.isClang "-lomp";

That is such a good question.
