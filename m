From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 18 Oct 2023 03:56:07 +0000
Message-ID: <259068.rc1363137262@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1362894333@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1362894333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1363137262
X-GitHub-Login: Madouura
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

IIRC, ``with;`` is only really bad when it's used in a wide scope. (I.E. the top of the file)
Putting ``with;`` here doesn't really introduce any problems.
