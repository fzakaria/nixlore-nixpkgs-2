From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Mon, 17 Jul 2023 20:24:54 +0000
Message-ID: <233581.rc1265861495@nixpkgs.nixlore.dev>
In-Reply-To: <233581.rc1263250172@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev> <233581.rc1263250172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#discussion_r1265861495
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-paths-hook.sh b/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-paths-hook.sh
> @@ -0,0 +1,66 @@
> [...]
> +
> +    # NOTE: We set -Xfatbin=-compress-all, which reduces the size of the compiled
> +    #   binaries. If binaries grow over 2GB, they will fail to link. This is a problem for us, as
> +    #   the default set of CUDA capabilities we build can regularly cause this to occur (for
> +    #   example, with Magma).
> +    #
> +    # @SomeoneSerge: original comment was made by @ConnorBaker in .../cudatoolkit/common.nix
> +    if [[ -z "${dontUseNVCCXfatbin-}" ]]; then

@SomeoneSerge any thoughts on the flag name? I saw that you marked this as resolved but kept `dontUseNVCCXfatbin`.
