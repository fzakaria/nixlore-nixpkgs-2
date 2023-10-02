From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchaudio: fix the cuda build
Date: Mon, 02 Oct 2023 11:51:14 +0000
Message-ID: <258563.rc1342589778@nixpkgs.nixlore.dev>
In-Reply-To: <258563.patch.a6cd76d7e992@nixpkgs.nixlore.dev>
References: <258563@nixpkgs.nixlore.dev> <258563.patch.a6cd76d7e992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258563#discussion_r1342589778
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -27,17 +27,30 @@ buildPythonPackage rec {
> [...]
>    ] ++ lib.optionals cudaSupport [
> -    cudaPackages.cudatoolkit
> +    cudaPackages.cuda_nvcc
>    ];
>    buildInputs = [
>      pybind11
>    ] ++ lib.optionals cudaSupport [
> -    cudaPackages.cudnn

torchaudio doesn't actually use cudnn (cf. e.g. https://github.com/pytorch/audio/issues/3472#issuecomment-1632634528)
