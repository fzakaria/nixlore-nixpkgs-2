From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: small clean up
Date: Thu, 01 Jun 2023 01:36:08 +0000
Message-ID: <235263.rc1212472279@nixpkgs.nixlore.dev>
In-Reply-To: <235263.patch.c12654760c29@nixpkgs.nixlore.dev>
References: <235263@nixpkgs.nixlore.dev> <235263.patch.c12654760c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235263#discussion_r1212472279
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -246,11 +246,11 @@ let
>      "--ghc-options=-haddock"
>    ];
>  
> -  postPhases = optional doInstallIntermediates [ "installIntermediatesPhase" ];
> +  postPhases = optional doInstallIntermediates "installIntermediatesPhase";

Is this semantically a no-op?
