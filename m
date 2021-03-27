From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Sat, 27 Mar 2021 18:16:04 +0000
Message-ID: <116826.rc602775405@nixpkgs.nixlore.dev>
In-Reply-To: <116826.patch.f6519a5191e5@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.patch.f6519a5191e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r602775405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/xa/dxa.nix b/pkgs/development/compilers/xa/dxa.nix
> @@ -9,18 +9,20 @@ stdenv.mkDerivation rec {
> [...]
>    dontConfigure = true;
>  
> -  postPatch = ''
> -    substituteInPlace Makefile \
> -      --replace "CC = gcc" "CC = ${stdenv.cc.targetPrefix}cc"
> -  '';
> +  makeFlags = [
> +    "CC:=$(CC)"

```suggestion
    "CC:=${stdenv.cc.targetPrefix}cc"
```
