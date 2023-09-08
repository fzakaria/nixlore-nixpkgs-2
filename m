From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: migrate to CUDA redist from CUDA Toolkit
Date: Fri, 08 Sep 2023 06:24:14 +0000
Message-ID: <249259.rc1319416804@nixpkgs.nixlore.dev>
In-Reply-To: <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
References: <249259@nixpkgs.nixlore.dev> <249259.patch.b0bd1943b329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249259#discussion_r1319416804
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -184,6 +167,25 @@ in buildPythonPackage rec {
> [...]
> +    substituteInPlace cmake/Dependencies.cmake \
> +      --replace \
> +        "{CUDA_SOURCE_DIR}/extras/CUPTI/include" \
> +        "ENV{CUPTI_INCLUDE_DIR}" \
> +      --replace \
> +        "{CUDA_SOURCE_DIR}/extras/CUPTI/lib64" \
> +        "ENV{CUPTI_LIBRARY_DIR}"
> +  ''

I opened https://github.com/pytorch/pytorch/pull/108847 to address this upstream. Perhaps we could pull that via a patch or just link to it in the code comment?
