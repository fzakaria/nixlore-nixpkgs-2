From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMavenPackage: add offline build feature flag
Date: Mon, 18 Sep 2023 14:03:58 +0000
Message-ID: <255243.rc1328782690@nixpkgs.nixlore.dev>
In-Reply-To: <255243.rc1326975041@nixpkgs.nixlore.dev>
References: <255243@nixpkgs.nixlore.dev> <255243.rc1326975041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255243#discussion_r1328782690
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/build-package.nix b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
> @@ -26,13 +29,28 @@ let
> [...]
> -      runHook preBuild
> +    buildPhase =
> +      if buildOffline
> +      then ''
> +        runHook preBuild
>  
> -      mvn package -Dmaven.repo.local=$out/.m2 ${mvnParameters}
> +        mvn dependency:go-offline -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}

@wegank Unfortunately, it does not work for all packages. I already tested this with dbeaver which fails:
https://github.com/dbeaver/dbeaver/issues/21217.

As a result, I used a feature flag and the `if ... then ''..'' else ''..''` syntax so that new packages can adopt this gradually without breaking existing packages such as dbeaver.
