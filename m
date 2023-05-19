From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire: fix build on darwin
Date: Fri, 19 May 2023 16:41:56 +0000
Message-ID: <232852.rc1199165788@nixpkgs.nixlore.dev>
In-Reply-To: <232852.rc1199161202@nixpkgs.nixlore.dev>
References: <232852@nixpkgs.nixlore.dev> <232852.rc1199161202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232852#discussion_r1199165788
X-GitHub-Login: figsoda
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

it works on non-darwin
