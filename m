From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: refactor
Date: Mon, 31 Jul 2023 21:04:20 +0000
Message-ID: <246393.rc1279877150@nixpkgs.nixlore.dev>
In-Reply-To: <246393.rc1279847322@nixpkgs.nixlore.dev>
References: <246393@nixpkgs.nixlore.dev> <246393.rc1279847322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246393#discussion_r1279877150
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

> Yes. That list actually only applies to the Linux derivations, while the darwin ones reside in `pkgs/development/compilers/openjdk/darwin`.

Taking a peek at the toplevel, it does do this switching, so you are entirely correct.

https://github.com/NixOS/nixpkgs/blob/e6027c265a563009d536a4e36228eee179f27505/pkgs/top-level/java-packages.nix#L54-L59

Which would explain why only a certain set of supported platforms shows up when you evaluate it. But this seems flawed to base the default on as well, as it is not clear that a package you package will also be automatically supporting Darwin systems as well.

This should likely be moved to a separate issue, as it is certainly diverging from `buildMavenPackage` relevancy.
