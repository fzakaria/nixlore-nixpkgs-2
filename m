From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.go gccgo bootstrap
Date: Mon, 26 Dec 2022 01:03:13 +0000
Message-ID: <207681.rc1057017633@nixpkgs.nixlore.dev>
In-Reply-To: <207681.rc1057013208@nixpkgs.nixlore.dev>
References: <207681@nixpkgs.nixlore.dev> <207681.rc1057013208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207681#discussion_r1057017633
X-GitHub-Login: yu-re-ka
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

I could not figure out why it caused a mass-rebuild. Thanks!
