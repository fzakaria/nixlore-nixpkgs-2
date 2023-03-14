From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magma: fix #220343 and separate CUDA build/run-time dependencies
Date: Tue, 14 Mar 2023 06:37:46 +0000
Message-ID: <220366.rc1135048161@nixpkgs.nixlore.dev>
In-Reply-To: <220366.patch.dcbb5ed9026f@nixpkgs.nixlore.dev>
References: <220366@nixpkgs.nixlore.dev> <220366.patch.dcbb5ed9026f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220366#discussion_r1135048161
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

Do we drop support for `cudaPackages_10`?
