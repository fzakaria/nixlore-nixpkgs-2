From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: bluespec: unstable-2021.03.29 -> 2021.07
Date: Fri, 27 Aug 2021 23:27:07 +0000
Message-ID: <135711.rc697763910@nixpkgs.nixlore.dev>
In-Reply-To: <135711.patch.ac9c414091cf@nixpkgs.nixlore.dev>
References: <135711@nixpkgs.nixlore.dev> <135711.patch.ac9c414091cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135711#discussion_r697763910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
> @@ -1,66 +1,29 @@
> [...]
> +, gmp-static, gperf, libX11, libpoly, perl, flex, bison, pkg-config, itktcl
> +, incrtcl, tcl, tk, verilog, xorg, yices, zlib, ghc, asciidoctor, tex # docs
>  }:
>  
>  let
> -  ghcWithPackages = ghc.withPackages (g: (with g; [old-time regex-compat syb split ]));
> +  ghcWithPackages =
> +    ghc.withPackages (g: (with g; [ old-time regex-compat syb split ]));

```suggestion
  ghcWithPackages = ghc.withPackages (g: (with g; [ old-time regex-compat syb split ]));
```
