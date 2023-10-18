From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 18 Oct 2023 07:13:32 +0000
Message-ID: <259068.rc1363361619@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1362894333@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1362894333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1363361619
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -31,27 +34,42 @@ buildPythonPackage rec {
> [...]
>      pkg-config
>      ninja
> -  ] ++ lib.optionals cudaSupport [
> -    cudaPackages.cuda_nvcc
> -  ];
> +  ] ++ lib.optionals cudaSupport (with cudaPackages; [
> +    cuda_nvcc
> +  ]);

reverted.
