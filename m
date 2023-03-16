From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc CUDA-related updates and fixes; add enableLto
Date: Thu, 16 Mar 2023 22:57:37 +0000
Message-ID: <221370.rc1139436165@nixpkgs.nixlore.dev>
In-Reply-To: <221370.patch.cd16931110f1@nixpkgs.nixlore.dev>
References: <221370@nixpkgs.nixlore.dev> <221370.patch.cd16931110f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221370#discussion_r1139436165
X-GitHub-Login: SomeoneSerge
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

~~Does anything break if we put `cuda_cudart` in `buildInputs` instead? As such, it's a shared library used at runtime~~ Oh, I see, all of the `-common` goes into `nativeBuildInputs` as well. And `opencv` won't discover them without `symlinkJoin`?
