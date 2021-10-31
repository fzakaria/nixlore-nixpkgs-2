From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: 5.0.0 -> 6.0.0
Date: Sun, 31 Oct 2021 22:29:39 +0000
Message-ID: <143422.rc739885201@nixpkgs.nixlore.dev>
In-Reply-To: <143422.rc739871563@nixpkgs.nixlore.dev>
References: <143422@nixpkgs.nixlore.dev> <143422.rc739871563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143422#discussion_r739885201
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -117,7 +119,10 @@ in stdenv.mkDerivation rec {
>      "-DCMAKE_INSTALL_RPATH=@loader_path/../lib" # needed for tools executables
>    ] ++ lib.optional (!stdenv.isx86_64) "-DARROW_USE_SIMD=OFF";
>  
> -  ARROW_XSIMD_URL = xsimd.src;
> +  ARROW_XSIMD_URL = fetchurl {
> +    url = "https://github.com/xtensor-stack/xsimd/archive/aeec9c872c8b475dedd7781336710f2dd2666cb2.tar.gz";
> +    sha256 = "09kvl962c6b0wnb7pb2n9dhvkflzwalgq6gwwi8628fgi9n1x10a";

Alternatively, I can refactor it to use `fetchFromGitHub` in a follow up.
