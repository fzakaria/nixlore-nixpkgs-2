From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMavenPackage: add offline build feature flag
Date: Mon, 18 Sep 2023 14:11:06 +0000
Message-ID: <255243.rc1328793866@nixpkgs.nixlore.dev>
In-Reply-To: <255243.rc1326979705@nixpkgs.nixlore.dev>
References: <255243@nixpkgs.nixlore.dev> <255243.rc1326979705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255243#discussion_r1328793866
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/build-package.nix b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
> @@ -26,13 +29,28 @@ let
>        maven
>      ];
>  
> -    buildPhase = ''
> -      runHook preBuild
> +    buildPhase =
> +      if buildOffline

@wegank If `buildOffline` is true, I want to execute `mvn dependency:go-offline` only (without executing `mvn package`) and if `buildOffline` is false then I want to use the same logic as now (only executing `mvn package`) so that all current packages still work.

I currently fail to see how I can achieve this logic with `lib.optionalString`. Maybe you can help?
