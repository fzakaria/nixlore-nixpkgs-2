From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.mkDerivation: New `intermediates` output
Date: Fri, 28 Apr 2023 17:06:17 +0000
Message-ID: <227985.rc1180637629@nixpkgs.nixlore.dev>
In-Reply-To: <227985.rc1180220442@nixpkgs.nixlore.dev>
References: <227985@nixpkgs.nixlore.dev> <227985.rc1180220442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227985#discussion_r1180637629
X-GitHub-Login: 9999years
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

Good idea. I updated this to install intermediates to `share/haskell/${ghc.version}/${pname}-${version}/dist`. I think it might be better to key them under `${pname}` rather than `${pname}-${version}`, though — we wouldn't want to have an incremental build cache miss just because a version number incremented. Let me know what you think.
