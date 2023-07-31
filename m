From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: refactor
Date: Mon, 31 Jul 2023 20:32:57 +0000
Message-ID: <246393.rc1279851961@nixpkgs.nixlore.dev>
In-Reply-To: <246393.rc1279847322@nixpkgs.nixlore.dev>
References: <246393@nixpkgs.nixlore.dev> <246393.rc1279847322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246393#discussion_r1279851961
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

This may also be a problem from `openjdk` meta attributes being too restrictive. This however I cannot confirm, as I hold no deep knowledge of why one has been chosen over the other, and primarily pointing out the differences in `meta.platforms` between two Java related derivations that should likely be equal.
