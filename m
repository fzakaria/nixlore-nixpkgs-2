From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magma: fix #220343 and separate CUDA build/run-time dependencies
Date: Thu, 09 Mar 2023 20:35:23 +0000
Message-ID: <220366.rc1131562797@nixpkgs.nixlore.dev>
In-Reply-To: <220366.rc1131561729@nixpkgs.nixlore.dev>
References: <220366@nixpkgs.nixlore.dev> <220366.rc1131561729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220366#discussion_r1131562797
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -119,15 +124,14 @@ stdenv.mkDerivation {
> [...]
>    buildInputs = [
>      libpthreadstubs
>      lapack
>      blas
> -  ] ++ lists.optionals cudaSupport [
> -    cuda_joined
> -  ] ++ lists.optionals rocmSupport [
> +  ] ++ lists.optional cudaSupport cuda-redist

also let's try to minimize our impact on the git blame by only touching line 129 if possible
