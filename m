From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Sun, 22 Oct 2023 15:16:56 +0000
Message-ID: <259068.rc1367922969@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1357277736@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1357277736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1367922969
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -307,6 +308,7 @@ in buildPythonPackage rec {
>        cuda_nvrtc.lib
>        cuda_nvtx.dev
>        cuda_nvtx.lib # -llibNVToolsExt
> +      cudatoolkit

So, replacing `STREQUAL` with `IN_LIST` does work, but then I encounter an error about [`CUDA::nvToolsExt`](https://github.com/pytorch/pytorch/blob/57c7aa12dbf71617bd21fe7e076df8e823b5b7bb/cmake/public/cuda.cmake#L70-L72) discovery. Idk why do they do that check manually, because they [do not ask for any specific components in `find_package(CUDAToolkit)`](https://github.com/pytorch/pytorch/blob/57c7aa12dbf71617bd21fe7e076df8e823b5b7bb/cmake/public/cuda.cmake#L59)
