From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Tue, 12 Apr 2022 23:58:01 +0000
Message-ID: <168380.rc848959300@nixpkgs.nixlore.dev>
In-Reply-To: <168380.rc848920646@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev> <168380.rc848920646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#discussion_r848959300
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-thrust/default.nix b/pkgs/development/libraries/nvidia-thrust/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, pkg-config
> +, cudaSupport ? config.cudaSupport or false
> +, cudaPackages
> +, symlinkJoin
> +, enableOpenmp ? true
> +, enableTbb ? false
> +, tbb
> +, hostSystem ? "CPP"

Skimming quickly through the docs, they have containers (e.g. vector) for the host memory, and containers for wherever accelerated computation is happening. The former is always CPU, but there are different execution policies (CPP=serial, openmp/tbb=parallel). The latter can run on CPU with the same policies, or it can run on an nvidia GPU ("CUDA")
