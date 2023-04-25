From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 25 Apr 2023 11:14:35 +0000
Message-ID: <227420.rc1176365650@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.b5a3a12884b5@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.b5a3a12884b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1176365650
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -74,7 +98,9 @@ in buildPythonPackage {
>      # Includes CUDA and Intel MKL, but redistributions of the binary are not limited.
>      # https://docs.nvidia.com/cuda/eula/index.html
>      # https://www.intel.com/content/www/us/en/developer/articles/license/onemkl-license-faq.html
> -    license = licenses.bsd3;
> +    # torch's license is BSD3.
> +    # torch-bin includes CUDA and MKL binaries, therefore unfreeRedistributable is set.
> +    license = with licenses; [ bsd3 issl unfreeRedistributable ];

Thank you for updating it! (I didn't know multiple licenses can be applied.)
