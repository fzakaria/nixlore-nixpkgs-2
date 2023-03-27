From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Mon, 27 Mar 2023 14:09:57 +0000
Message-ID: <221652.rc1149305115@nixpkgs.nixlore.dev>
In-Reply-To: <221652.rc1148304503@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.rc1148304503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1149305115
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -74,7 +93,9 @@ in buildPythonPackage {
>      # Includes CUDA and Intel MKL, but redistributions of the binary are not limited.
>      # https://docs.nvidia.com/cuda/eula/index.html
>      # https://www.intel.com/content/www/us/en/developer/articles/license/onemkl-license-faq.html
> -    license = licenses.bsd3;
> +    # torch's license is BSD3.
> +    # torch-bin includes CUDA and MKL binaries, therefore unfreeRedistributable is set.
> +    license = licenses.unfreeRedistributable;

I'm very much in support of this change! However, this definitely should go in a separate git commit. Maybe even in a separate pull request for the affected people to land on and leave comments
