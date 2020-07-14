From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Tue, 14 Jul 2020 03:38:19 +0000
Message-ID: <92997.rc454079444@nixpkgs.nixlore.dev>
In-Reply-To: <92997.rc453841553@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev> <92997.rc453841553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#discussion_r454079444
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17498,6 +17498,14 @@ in
>  
>    librealsense = callPackage ../development/libraries/librealsense { };
>  
> +  librealsenseWithCuda = callPackage ../development/libraries/librealsense {
> +    cudaSupport = true;
> +  };
> +
> +  librealsenseWithoutCuda = callPackage ../development/libraries/librealsense {

the "default" version uses config to switch, whereas this one forces to always "not" use cuda
