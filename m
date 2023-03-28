From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 28 Mar 2023 05:28:03 +0000
Message-ID: <221652.rc1150044539@nixpkgs.nixlore.dev>
In-Reply-To: <221652.rc1148304503@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.rc1148304503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1150044539
X-GitHub-Login: junjihashimoto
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

@SomeoneSerge 
I've created a sparate git commit to update the license  to unfreeRedistributable.
