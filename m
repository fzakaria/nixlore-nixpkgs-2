From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magma: fix #220343 and separate CUDA build/run-time dependencies
Date: Thu, 16 Mar 2023 02:59:57 +0000
Message-ID: <220366.rc1138032313@nixpkgs.nixlore.dev>
In-Reply-To: <220366.rc1135048161@nixpkgs.nixlore.dev>
References: <220366@nixpkgs.nixlore.dev> <220366.rc1135048161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220366#discussion_r1138032313
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -119,14 +126,16 @@ stdenv.mkDerivation {
> [...]
>  
>    buildInputs = [
>      libpthreadstubs
>      lapack
>      blas
>    ] ++ lists.optionals cudaSupport [
> -    cuda_joined
> +    cuda-redist

Hmm... I realize that because I'm using `cudaPackages`, this won't work with anything prior to CUDA 11.4, since that's when we got redistributables, right? In that case, I guess I accidentally dropped support in https://github.com/NixOS/nixpkgs/pull/217410.

Thoughts? Magma can (does?) support CUDA 10, but the only consumer in Nixpkgs is PyTorch, and they dropped support for CUDA 10 in their latest release.
