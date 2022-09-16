From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simg2img: Add support for darwin platforms
Date: Fri, 16 Sep 2022 16:55:04 +0000
Message-ID: <191518.rc973217662@nixpkgs.nixlore.dev>
In-Reply-To: <191518.patch.71abff51b167@nixpkgs.nixlore.dev>
References: <191518@nixpkgs.nixlore.dev> <191518.patch.71abff51b167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191518#discussion_r973217662
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/simg2img/default.nix b/pkgs/tools/filesystems/simg2img/default.nix
> @@ -13,13 +13,17 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ zlib ];
>  
> +  preConfigure = lib.optionals stdenv.isDarwin ''
> +    substituteInPlace Makefile --replace "g++" "/usr/bin/g++"
> +  '';
> +
>    makeFlags = [ "PREFIX=$(out)" ];

Let's use the compiler from the `stdenv` by updating `makeFlags`:

```
makeFlags = [ "PREFIX=$(out)" "CXX:=$(CXX)" "DEP_CXX:=$(CXX)" ];
```
