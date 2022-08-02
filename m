From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghdl: use gnat11 to unbreak build
Date: Tue, 02 Aug 2022 13:59:34 +0000
Message-ID: <184352.rc935633347@nixpkgs.nixlore.dev>
In-Reply-To: <184352.patch.b2094cc11d2a@nixpkgs.nixlore.dev>
References: <184352@nixpkgs.nixlore.dev> <184352.patch.b2094cc11d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184352#discussion_r935633347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghdl/default.nix b/pkgs/development/compilers/ghdl/default.nix
> @@ -1,8 +1,9 @@
> -{ stdenv, fetchFromGitHub, fetchpatch, callPackage, gnat, zlib, llvm, lib
> +{ stdenv, fetchFromGitHub, fetchpatch, callPackage, gnat11, zlib, llvm, lib
>  , backend ? "mcode" }:
>  
>  assert backend == "mcode" || backend == "llvm";
>  
> +let gnat = gnat11; in  # ghdl-1.0.0 does not build with gnat12

```suggestion
```
Please move the overwrite to top-level
