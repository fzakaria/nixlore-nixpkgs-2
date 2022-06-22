From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Wed, 22 Jun 2022 22:02:53 +0000
Message-ID: <178397.rc904275544@nixpkgs.nixlore.dev>
In-Reply-To: <178397.rc904095155@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.rc904095155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904275544
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    cudatoolkit
> +    cudaPackages.cudnn
> +    cudaPackages.tensorrt
> +  ];
> +
> +  checkPhase = ''
> +    # tensorrt.Builder may fail into an infinite loop, hence the timeout.
> +    timeout 3 python3 -c 'import tensorrt; assert tensorrt.Builder(tensorrt.Logger())'

> This gives `[06/22/2022-17:53:03] [TRT] [E] 1: [checkMacros.cpp::catchCudaError::271] Error Code 1: Cuda Runtime (CUDA driver version is insufficient for CUDA runtime version)`.
> […]
> You'll have to test the actual functionality manually, outside the sandbox

I was afraid of something like this.  I get the exact same error message outside of the sandbox, so I could not be sure.  Now I know.
