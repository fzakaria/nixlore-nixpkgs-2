From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Thu, 12 Oct 2023 19:18:32 +0000
Message-ID: <260745.rc1357295158@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1357295158
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -106,15 +115,25 @@ stdenv.mkDerivation rec {
> [...]
>      python3Packages.pybind11
>      python3Packages.packaging
>    ] ++ lib.optionals stdenv.isDarwin [
>      Foundation
>      iconv
> -  ];
> +  ] ++ lib.optionals cudaSupport (with cudaPackages; [
> +    cudatoolkit

`cudatoolkit` is slated for eventual deprecation. Instead we recommend using the "redist" packages: `cudaPackages.cuda_*`. For an example, see [the bitsandbytes derivation](https://github.com/NixOS/nixpkgs/blob/d48c7318283b64de6a41b2c68e28fc292a755ca0/pkgs/development/python-modules/bitsandbytes/default.nix).
