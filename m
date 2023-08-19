From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: unstable-2021-04-29 -> unstable-2023-04-13
Date: Sat, 19 Aug 2023 14:11:51 +0000
Message-ID: <249554.rc1299196096@nixpkgs.nixlore.dev>
In-Reply-To: <249554.patch.6a9e12d552a5@nixpkgs.nixlore.dev>
References: <249554@nixpkgs.nixlore.dev> <249554.patch.6a9e12d552a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249554#discussion_r1299196096
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
> @@ -1,45 +1,62 @@
> [...]
> +  ];
>  
> -  nativeBuildInputs = [ addOpenGLRunpath ];
> +  buildInputs = [
> +    cuda_cudart
> +    cuda_nvcc
> +    libcublas
> +  ];

Wow, how did you get it to work without explicit `-L`'s and `-I`'s? Are they still necessary?
