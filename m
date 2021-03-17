From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix typos in xa and dxa
Date: Wed, 17 Mar 2021 21:57:41 +0000
Message-ID: <116662.rc596410976@nixpkgs.nixlore.dev>
In-Reply-To: <116662.patch.9b611eb998f3@nixpkgs.nixlore.dev>
References: <116662@nixpkgs.nixlore.dev> <116662.patch.9b611eb998f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116662#discussion_r596410976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/xa/dxa.nix b/pkgs/development/compilers/xa/dxa.nix
> @@ -18,9 +18,8 @@ stdenv.mkDerivation rec {
>    dontConfigure = true;
>  
>    postPatch = ''
> -    substituteInPlace \
> -      --replace "CC = gcc" "CC = cc' \
> -        Makefile
> +    substituteInPlace Makefile \
> +      --replace "CC = gcc" "CC = cc"

```suggestion
      --replace "CC = gcc" "CC = ${stdenv.cc.targetPrefix}cc"
```
