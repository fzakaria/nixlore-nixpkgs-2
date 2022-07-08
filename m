From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] go_1_18: Use apple_sdk_11_0.callPackage
Date: Fri, 08 Jul 2022 12:08:39 +0000
Message-ID: <180704.rc916754766@nixpkgs.nixlore.dev>
In-Reply-To: <180704.patch.69b4db61ed66@nixpkgs.nixlore.dev>
References: <180704@nixpkgs.nixlore.dev> <180704.patch.69b4db61ed66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180704#discussion_r916754766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13407,8 +13360,8 @@ with pkgs;
>      buildPackages = buildPackages // { stdenv = buildPackages.gcc8Stdenv; };
>    });
>  
> -  go_1_18 = callPackage ../development/compilers/go/1.18.nix {
> -    inherit (darwin.apple_sdk.frameworks) Security Foundation;
> +  go_1_18 = darwin.apple_sdk_11_0.callPackage ../development/compilers/go/1.18.nix {
> +    inherit (darwin.apple_sdk_11_0.frameworks) Security Foundation;
>    };

I wouldn't mind a comment here
