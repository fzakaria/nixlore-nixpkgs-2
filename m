From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.mkDerivation: New `intermediates` output
Date: Fri, 28 Apr 2023 10:15:24 +0000
Message-ID: <227985.rc1180220442@nixpkgs.nixlore.dev>
In-Reply-To: <227985.patch.1535bd0c58e0@nixpkgs.nixlore.dev>
References: <227985@nixpkgs.nixlore.dev> <227985.patch.1535bd0c58e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227985#discussion_r1180220442
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -558,6 +585,14 @@ stdenv.mkDerivation ({
>      runHook postInstall
>    '';
>  
> +  ${if doInstallIntermediates then "installIntermediatesPhase" else null} = ''
> +    runHook preInstallIntermediates
> +    installIntermediatesDir=${if enableSeparateIntermediatesOutput then "$intermediates" else "$out"}
> +    mkdir -p $installIntermediatesDir/dist
> +    cp -r dist/build $installIntermediatesDir/dist

I wonder if we can find a better dir for this (under share?) that includes pname and version so there are no collisions if `enableSeparateIntermediatesOutput` is false and it is installed by accident.
