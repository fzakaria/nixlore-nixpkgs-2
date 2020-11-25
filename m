From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix cross-compilation
Date: Wed, 25 Nov 2020 05:00:50 +0000
Message-ID: <104775.rc530109195@nixpkgs.nixlore.dev>
In-Reply-To: <104775.patch.f0c3eef251dc@nixpkgs.nixlore.dev>
References: <104775@nixpkgs.nixlore.dev> <104775.patch.f0c3eef251dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104775#discussion_r530109195
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
> @@ -26,8 +24,16 @@ stdenv.mkDerivation {
>    # -fno-strict-overflow is not a supported argument in clang on darwin
>    hardeningDisable = lib.optionals stdenv.isDarwin ["strictoverflow"];
>  
> +  enableParallelBuilding = true;

```suggestion
```
Fails immediately and consistently on my system, there's a race condition in creation of chicken-config.h

```
chicken.h:48:11: fatal error: chicken-config.h: No such file or directory
```
