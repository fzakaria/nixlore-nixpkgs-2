From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magma: fix #220343 and separate CUDA build/run-time dependencies
Date: Thu, 16 Mar 2023 13:32:10 +0000
Message-ID: <220366.rc1138670875@nixpkgs.nixlore.dev>
In-Reply-To: <220366.rc1135048161@nixpkgs.nixlore.dev>
References: <220366@nixpkgs.nixlore.dev> <220366.rc1135048161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220366#discussion_r1138670875
X-GitHub-Login: SomeoneSerge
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

> won't work with anything prior to CUDA 11.4

Yes

> dropped support in ...

Oh, indeed. Maybe it's just time to prune and drop a notice in release notes. We can keep `cudaPackages_10` around for legacy packages that won't work without it, but when a package supports redist, let's default to only supporting redist. Thoughts? CC @samuela

at least right now my feeling is that it's better to support well the things we actually use, than do a poor job at stretching for things we don't even know users for
