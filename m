From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix typos in xa and dxa
Date: Wed, 17 Mar 2021 21:58:00 +0000
Message-ID: <116662.rc596411140@nixpkgs.nixlore.dev>
In-Reply-To: <116662.patch.6603130e7e1a@nixpkgs.nixlore.dev>
References: <116662@nixpkgs.nixlore.dev> <116662.patch.6603130e7e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116662#discussion_r596411140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/xa/xa.nix b/pkgs/development/compilers/xa/xa.nix
> @@ -15,13 +15,12 @@ stdenv.mkDerivation rec {
>    dontConfigure = true;
>  
>    postPatch = ''
> -    substitueInPlace \
> +    substituteInPlace Makefile
>        --replace "DESTDIR" "PREFIX" \
>        --replace "CC = gcc" "CC = cc" \
>        --replace "LDD = gcc" "LDD = ld" \

```suggestion
      --replace "CC = gcc" "CC = ${stdenv.cc.targetPrefix}cc" \
      --replace "LDD = gcc" "LDD = ${stdenv.cc.targetPrefix}cc" \
```
