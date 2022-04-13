From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Wed, 13 Apr 2022 01:54:45 +0000
Message-ID: <168380.rc849003196@nixpkgs.nixlore.dev>
In-Reply-To: <168380.patch.83b4eec3622f@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev> <168380.patch.83b4eec3622f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#discussion_r849003196
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-thrust/default.nix b/pkgs/development/libraries/nvidia-thrust/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  "OMP" # Parallel with OpenMP
> +  "TBB" # Parallel with Intel TBB
> +  "CUDA" # Parallel on GPU
> +];
> +
> +# Policy for host_vector<T>
> +# Always lives on CPU, but execution can be made parallel
> +assert builtins.elem hostSystem [ "CPP" "OMP" "TBB" ];

😍
