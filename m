From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire: fix build on darwin
Date: Fri, 19 May 2023 16:36:40 +0000
Message-ID: <232852.rc1199161202@nixpkgs.nixlore.dev>
In-Reply-To: <232852.patch.f7c59ea08cbd@nixpkgs.nixlore.dev>
References: <232852@nixpkgs.nixlore.dev> <232852.patch.f7c59ea08cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232852#discussion_r1199161202
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19577,7 +19577,7 @@ with pkgs;
>  
>    armadillo = callPackage ../development/libraries/armadillo { };
>  
> -  arrayfire = callPackage ../development/libraries/arrayfire { };
> +  arrayfire = darwin.apple_sdk_11_0.callPackage ../development/libraries/arrayfire { };

is this darwin.apple_sdk_11_0. actually correct? won't this fail on non-darwin?
