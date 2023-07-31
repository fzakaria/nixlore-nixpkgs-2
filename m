From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: refactor
Date: Mon, 31 Jul 2023 20:27:38 +0000
Message-ID: <246393.rc1279847322@nixpkgs.nixlore.dev>
In-Reply-To: <246393.patch.e0f32f89449c@nixpkgs.nixlore.dev>
References: <246393@nixpkgs.nixlore.dev> <246393.patch.e0f32f89449c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246393#discussion_r1279847322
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

I am unsure if this would be correct, since `maven.meta.platforms` includes a lot more platforms than what `jre`/`jdk`/`openjdk` is stated to support as architectures.

https://github.com/NixOS/nixpkgs/blob/94afc043d55e0f170a9d8d659397db7ab152f7d4/pkgs/development/compilers/openjdk/meta.nix#L6

https://github.com/NixOS/nixpkgs/blob/30464bb5c54d8c706443f433db6777284b8a99d2/pkgs/development/tools/build-managers/apache-maven/default.nix#L47

This may be an issue of how the `maven` package itself is labelled, as I am unsure if we ship jdk packages for all of these. But this should be looked into deeper.
