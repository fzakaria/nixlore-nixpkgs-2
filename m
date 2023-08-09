From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Wed, 09 Aug 2023 10:46:38 +0000
Message-ID: <243619.rc1288298114@nixpkgs.nixlore.dev>
In-Reply-To: <243619.patch.640b562659af@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.patch.640b562659af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1288298114
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -394,6 +388,14 @@ stdenv.mkDerivation (rec {
>    requiredSystemFeatures = [ "big-parallel" ];
>  
>    postInstall = ''
> +    # Make the installed GHC use the host platform's tools.
> +    sed -i $out/lib/${targetPrefix}${passthru.haskellCompilerName}/settings \
> +      -e "s!$CC!${installCC}/bin/${installCC.targetPrefix}cc!g" \
> +      -e "s!$CXX!${installCC}/bin/${installCC.targetPrefix}c++!g" \
> +      -e "s!$LD!${installCC.bintools}/bin/${installCC.bintools.targetPrefix}ld${lib.optionalString useLdGold ".gold"}!g" \

Here technically a separate useGold condition makes sense, but I don't think bintools can in practice differ between `pkgsHostTarget` and `pkgsBuildTarget`.
