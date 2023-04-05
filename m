From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 05 Apr 2023 19:36:37 +0000
Message-ID: <224848.rc1158936007@nixpkgs.nixlore.dev>
In-Reply-To: <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev> <224848.patch.6b7ccec01cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#discussion_r1158936007
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-DCUDA_CUDART_LIBRARY=${cuda_cudart}/lib/libcudart.so"
> +    "-DLIBNVRTC_LIBRARY_DIR=${cudatoolkit}/lib"
> +    "-DCUDA_NVRTC_LIB=${cudatoolkit}/lib/libnvrtc.so" # or from cuda_nvrtc?
> +    "-DCUDA_ARCH=${builtins.toString cudaArch}"
> +  ];
> +
> +  installPhase = ''
> +    install -Dm644 libxmrig-cuda.so $out/lib/libxmrig-cuda.so

Doesn't upstream's cmake have INSTALL targets? This is rather unclean and might complicate cross-compilation, but we don't have to address this right now
