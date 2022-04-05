From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Tue, 05 Apr 2022 02:06:20 +0000
Message-ID: <167250.rc842273487@nixpkgs.nixlore.dev>
In-Reply-To: <167250.patch.3655e56e5832@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev> <167250.patch.3655e56e5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#discussion_r842273487
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26411,9 +26411,15 @@ with pkgs;
>  
>    gpsprune = callPackage ../applications/misc/gpsprune { };
>  
> -  gpu-screen-recorder = callPackage ../applications/video/gpu-screen-recorder { };
> +  gpu-screen-recorder = callPackage ../applications/video/gpu-screen-recorder {
> +    # rm me as soon as this package gains the support for cuda 11
> +    cudatoolkit = cudatoolkit_10;

I couldn't find means to remove `sm_30` from the gencode list, so building with cuda10 for now

CC @babbaj
