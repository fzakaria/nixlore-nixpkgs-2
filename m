From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio: default to openimageio2, rename 1.x to openimageio_1
Date: Thu, 05 Jan 2023 02:13:06 +0000
Message-ID: <209104.rc1062048636@nixpkgs.nixlore.dev>
In-Reply-To: <209104.patch.ef4d0b8c2623@nixpkgs.nixlore.dev>
References: <209104@nixpkgs.nixlore.dev> <209104.patch.ef4d0b8c2623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209104#discussion_r1062048636
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31414,11 +31414,11 @@ with pkgs;
> [...]
>  
> -  openimageio = callPackage ../applications/graphics/openimageio {
> +  openimageio_1 = callPackage ../development/libraries/openimageio/1.x.nix {
>      boost = boost175;
>    };
>  
> -  openimageio2 = darwin.apple_sdk_11_0.callPackage ../applications/graphics/openimageio/2.x.nix { };
> +  openimageio = darwin.apple_sdk_11_0.callPackage ../development/libraries/openimageio/default.nix { };

Could be shortened:
```suggestion
  openimageio = darwin.apple_sdk_11_0.callPackage ../development/libraries/openimageio { };
```
