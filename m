From: "katanallama" <katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 02:41:41 +0000
Message-ID: <222273.c1480514931@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1480514931
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at https://github.com/openai/triton/blob/bd5c2117f62c73a9e922d5e93353a39ab3ac269b/python/triton/compiler.py#L1368, you can hack around with
> 
> ```shell
> CUDA_PATH=/run/opengl-driver/lib python torch-compile-tutorial-01.py
> ```
> 
> The next issue is that ~triton's build script~ setuptools (?) spoils ptxas: it cleared the runpath and dropped the `+x` flag.

I believe https://github.com/NixOS/nixpkgs/blob/6d777202f4e4cb53de2965c639d660ee189a3a0f/pkgs/development/python-modules/triton/bin.nix#L47 fixes the ptxas issue as it's still executable for me.
