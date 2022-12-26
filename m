From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.go gccgo bootstrap
Date: Mon, 26 Dec 2022 00:27:01 +0000
Message-ID: <207681.rc1057013418@nixpkgs.nixlore.dev>
In-Reply-To: <207681.patch.1dd5b2eda593@nixpkgs.nixlore.dev>
References: <207681@nixpkgs.nixlore.dev> <207681.patch.1dd5b2eda593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207681#discussion_r1057013418
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
> @@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
>    GO386 = "softfloat"; # from Arch: don't assume sse2 on i686
>    CGO_ENABLED = 1;
>  
> -  GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
> +  GOROOT_BOOTSTRAP = goBootstrap;

```suggestion
  GOROOT_BOOTSTRAP = if stdenv.buildPlatform.isMusl then goBootstrap else "${goBootstrap}/share/go";
```
