From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Wed, 20 Apr 2022 17:31:34 +0000
Message-ID: <168745.rc854388252@nixpkgs.nixlore.dev>
In-Reply-To: <168745.patch.befe56a1ee1d@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.patch.befe56a1ee1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r854388252
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -30,23 +30,58 @@
> [...]
> +      cuda_nvrtc
> +      cuda_cudart
> +      libcublas
> +      libcufft
> +      libcusolver
> +      libcusparse
> +      libcurand
> +      nccl.dev

it is preferable to use `lib.getDev` and `lib.getOut` over directly referring to outputs because this will keep functioning if outputs are being removed.
