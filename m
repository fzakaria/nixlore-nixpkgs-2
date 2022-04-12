From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Tue, 12 Apr 2022 23:49:35 +0000
Message-ID: <168380.rc848955942@nixpkgs.nixlore.dev>
In-Reply-To: <168380.rc848920646@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev> <168380.rc848920646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#discussion_r848955942
X-GitHub-Login: r-burns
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

Thrust exposes `host` and `device` counterparts of structures such as host_vector and device_vector, and the HOST_SYSTEM/DEVICE_SYSTEM macros select their respective backends.

I don't think it makes sense for these to be package arguments though, because thrust is header-only and the backend is chosen at compile-time using macros.
