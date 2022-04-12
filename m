From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Tue, 12 Apr 2022 15:49:32 +0000
Message-ID: <168380.rc848596356@nixpkgs.nixlore.dev>
In-Reply-To: <168380.patch.83b4eec3622f@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev> <168380.patch.83b4eec3622f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#discussion_r848596356
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-thrust/default.nix b/pkgs/development/libraries/nvidia-thrust/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, enableOpenmp ? true
> +, enableTbb ? false
> +, tbb
> +, hostSystem ? "CPP"
> +, deviceSystem ? let
> +    devices = lib.optional cudaSupport "CUDA"
> +      ++ lib.optional enableTbb "TBB"
> +      ++ lib.optional enableOpenmp "OMP"

nit: I'm personally of the opinion that `lib.optional` was a mistake, and `lib.optionals` ought to be preferred. https://discourse.nixos.org/t/lib-optional-considered-harmful/7081
