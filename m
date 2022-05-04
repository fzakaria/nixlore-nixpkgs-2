From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly: fix darwin override
Date: Wed, 04 May 2022 10:56:50 +0000
Message-ID: <171438.rc864701725@nixpkgs.nixlore.dev>
In-Reply-To: <171438.rc864297270@nixpkgs.nixlore.dev>
References: <171438@nixpkgs.nixlore.dev> <171438.rc864297270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171438#discussion_r864701725
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -251,12 +251,17 @@ self: super: ({
> [...]
> +  streamly = overrideCabal (drv: {
>      libraryFrameworkDepends = [
>        darwin.apple_sdk.frameworks.Cocoa
>      ] ++ (drv.libraryFrameworkDepends or []);
> -  }) super.streamly_0_8_1_1;
> +  }) super.streamly;
> +
> +  streamly_0_8_2 = overrideCabal (drv: {

okay, i noticed that there's already a 
`  streamly = addBuildDepend darwin.apple_sdk.frameworks.Cocoa super.streamly;`

on line 33
