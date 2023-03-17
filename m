From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc CUDA-related updates and fixes; add enableLto
Date: Fri, 17 Mar 2023 13:55:40 +0000
Message-ID: <221370.rc1140270366@nixpkgs.nixlore.dev>
In-Reply-To: <221370.rc1139436165@nixpkgs.nixlore.dev>
References: <221370@nixpkgs.nixlore.dev> <221370.rc1139436165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221370#discussion_r1140270366
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -227,6 +229,33 @@ let
> [...]
> +  ] ++ lib.optionals enableCufft [
> +    libcufft # cufft.h
> +  ];
> +
> +  cuda-native-redist = symlinkJoin {
> +    name = "cuda-native-redist-${cudaVersion}";
> +    paths = with cudaPackages; [
> +      cuda_cudart # cuda_runtime.h

That's right! Unfortunately both the build and runtime dependencies need to be symlinked together :(
