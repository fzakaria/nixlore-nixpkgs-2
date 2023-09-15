From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMavenPackage: add offline build feature flag
Date: Fri, 15 Sep 2023 08:27:56 +0000
Message-ID: <255243.rc1326975041@nixpkgs.nixlore.dev>
In-Reply-To: <255243.patch.b2c5d08055f6@nixpkgs.nixlore.dev>
References: <255243@nixpkgs.nixlore.dev> <255243.patch.b2c5d08055f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255243#discussion_r1326975041
X-GitHub-Login: wegank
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

We might consider dropping the old `buildPhase` if it works for all packages (to be tested). `mvnHash` should however be updated globally.
