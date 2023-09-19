From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMavenPackage: add offline build feature flag
Date: Tue, 19 Sep 2023 08:24:00 +0000
Message-ID: <255243.rc1329755449@nixpkgs.nixlore.dev>
In-Reply-To: <255243.rc1326979705@nixpkgs.nixlore.dev>
References: <255243@nixpkgs.nixlore.dev> <255243.rc1326979705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255243#discussion_r1329755449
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

@wegank Thank you for showing me how to achieve this with `lib.optionalString`.
