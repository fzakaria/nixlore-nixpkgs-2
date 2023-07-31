From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: refactor
Date: Mon, 31 Jul 2023 20:54:58 +0000
Message-ID: <246393.rc1279869750@nixpkgs.nixlore.dev>
In-Reply-To: <246393.rc1279847322@nixpkgs.nixlore.dev>
References: <246393@nixpkgs.nixlore.dev> <246393.rc1279847322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246393#discussion_r1279869750
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/build-package.nix b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
> @@ -53,4 +60,8 @@ stdenv.mkDerivation (rec {
>  
>      runHook postBuild
>    '';
> -} // builtins.removeAttrs args [ "mvnFetchExtraArgs" ])
> +
> +  meta = args.meta or { } // {
> +    platforms = args.meta.platforms or maven.meta.platforms;

But then, any tool like `maven` being set to `lib.platforms.unix` will still build `jdk` for all `.unix` platforms inside hydra that it supports (from my understanding) as part of its build step...

I am not really sure what is going on there. Seeing as @edwtjo is the only maintainer listed for `openjdk` now, and [they have not commited to openjdk inside nixpkgs since 2016](https://github.com/NixOS/nixpkgs/commits/8c588942d0017a86a4b162c9681d2194248b322b/pkgs/development/compilers/openjdk?author=edwtjo), there might not be a good straight answer to find without some digging.

But if you (@edwtjo) know anything, please do feel free to share wisdom.
