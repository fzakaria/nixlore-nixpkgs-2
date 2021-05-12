From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atinout: fix darwin build
Date: Wed, 12 May 2021 15:44:57 +0000
Message-ID: <122634.rc631162851@nixpkgs.nixlore.dev>
In-Reply-To: <122634.patch.23f0506b4256@nixpkgs.nixlore.dev>
References: <122634@nixpkgs.nixlore.dev> <122634.patch.23f0506b4256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122634#discussion_r631162851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/atinout/default.nix b/pkgs/tools/networking/atinout/default.nix
> @@ -4,8 +4,8 @@ stdenv.mkDerivation rec {
>    name = "atinout-${version}";
>    version = "0.9.2-alpha";
>  
> -  NIX_CFLAGS_COMPILE = "-Werror=implicit-fallthrough=0";
> -  LANG = "C.UTF-8";
> +  NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.cc.isClang) "-Werror=implicit-fallthrough=0";
> +  LANG = if stdenv.isDarwin then "en_US.UTF-8" else "C.UTF-8";

```suggestion
  LC_LANG = if stdenv.isDarwin then "en_US.UTF-8" else "C.UTF-8";
```
Maybe that works
