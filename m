From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Wed, 22 Jun 2022 18:24:34 +0000
Message-ID: <178397.rc904101798@nixpkgs.nixlore.dev>
In-Reply-To: <178397.rc904095155@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev> <178397.rc904095155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#discussion_r904101798
X-GitHub-Login: SomeoneSerge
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

Oh, and we're missing `/run/opengl-driver/lib` in the rpath as well. In the python wrapper and in `cudaPackages.tensorrt`
Use  `cudaPackages.autoAddOpenGLRunpathHook` (I hope I spelled it right, it's quite a name)
