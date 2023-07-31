From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: refactor
Date: Mon, 31 Jul 2023 20:38:48 +0000
Message-ID: <246393.rc1279856810@nixpkgs.nixlore.dev>
In-Reply-To: <246393.rc1279847322@nixpkgs.nixlore.dev>
References: <246393@nixpkgs.nixlore.dev> <246393.rc1279847322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246393#discussion_r1279856810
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

As i see you successfully built packages with maven on `aarch64-darwin`, which we wrap with `jdk` and is itself a java application. Could you see if you can run any of these built packages on `aarch64-darwin`? As it seems strange they would even be built with how `meta.platforms` is set in `openjdk`.

https://github.com/NixOS/nixpkgs/blob/30464bb5c54d8c706443f433db6777284b8a99d2/pkgs/development/tools/build-managers/apache-maven/default.nix#L30-L31

Might be sandbox related? I am not sure how nix works on darwin.
