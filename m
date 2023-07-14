From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Fri, 14 Jul 2023 03:21:21 +0000
Message-ID: <233581.rc1263250172@nixpkgs.nixlore.dev>
In-Reply-To: <233581.r1529535255@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev> <233581.r1529535255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#discussion_r1263250172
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

```suggestion
    if [[ -z "${dontCompressFatbin-}" ]]; then
```

I think this name is more apt. This flag shouldn't change whether we use fatbins or not (that depends on whether we're targeting more than on capability and some other compiler flags, IIRC) so I feel that the current name is a bit misleading.
