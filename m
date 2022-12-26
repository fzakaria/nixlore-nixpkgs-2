From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.go gccgo bootstrap
Date: Mon, 26 Dec 2022 00:24:46 +0000
Message-ID: <207681.rc1057013208@nixpkgs.nixlore.dev>
In-Reply-To: <207681.patch.1dd5b2eda593@nixpkgs.nixlore.dev>
References: <207681@nixpkgs.nixlore.dev> <207681.patch.1dd5b2eda593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207681#discussion_r1057013208
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
> @@ -17,7 +17,7 @@
>  }:
>  
>  let
> -  goBootstrap = buildPackages.callPackage ./bootstrap116.nix { };
> +  goBootstrap = if stdenv.buildPlatform.isMusl then buildPackages.gccgo else "${buildPackages.callPackage ./bootstrap116.nix {}}/share/go";

Changing this causes the mass rebuild and breaks the non-musl bootstrap, it's also used as passthru and disallowedReferences. Easier to leave it as it is.
```suggestion
  goBootstrap = if stdenv.buildPlatform.isMusl then buildPackages.gccgo else buildPackages.callPackage ./bootstrap116.nix { };
```
