From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] opencv: misc CUDA-related updates and fixes; add enableLto
Date: Fri, 10 Mar 2023 05:14:07 +0000
Message-ID: <218044.rc1131955337@nixpkgs.nixlore.dev>
In-Reply-To: <218044@nixpkgs.nixlore.dev>
References: <218044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218044#discussion_r1131955337
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -227,6 +229,22 @@ let
> [...]
> +      cuda_cudart # cuda_runtime.h
> +      cuda_nvcc
> +      libnpp
> +    ] ++ lib.optional enableCublas libcublas
> +      ++ lib.optional enableCudnn cudnn
> +      ++ lib.optional enableCufft libcufft
> +    );
> +   };

@ConnorBaker break this into the `cuda-native-redist`/`cuda-redist` pattern you've used previously.
