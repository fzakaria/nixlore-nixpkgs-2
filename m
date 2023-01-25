From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gd4o: fix build on darwin and probably on linux
Date: Wed, 25 Jan 2023 10:05:25 +0000
Message-ID: <212502.rc1086434726@nixpkgs.nixlore.dev>
In-Reply-To: <212502.patch.fd1a6a66722d@nixpkgs.nixlore.dev>
References: <212502@nixpkgs.nixlore.dev> <212502.patch.fd1a6a66722d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212502#discussion_r1086434726
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gd4o/default.nix b/pkgs/development/ocaml-modules/gd4o/default.nix
> @@ -12,6 +12,9 @@ stdenv.mkDerivation rec {
>    buildInputs = [ ocaml findlib libjpeg libpng ];
>    propagatedBuildInputs = [ gd zlib freetype ];
>  
> +  prePatch = ''
> +    substituteInPlace Makefile --replace gcc cc
> +  '';

```suggestion
  makeFlags = [
    "CC=${stdenv.cc.targetPrefix}cc"
  ];
```
