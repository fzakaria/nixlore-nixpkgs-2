From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 12:43:53 +0000
Message-ID: <222273.rc1146133303@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1145688098@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1145688098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1146133303
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +    + ''
> +      cd python/
> +    ''
> +    # Work around download_and_copy_ptxas()
> +    + ''
> +      dst_cuda="$PWD/triton/third_party/cuda/bin"
> +      mkdir -p "$dst_cuda"
> +      ln -s "${ptxas}" "$dst_cuda/"

To be clear: right now upstream requires (downloads) `cuda_nvcc` in their `setup.py` and their code doesn't check for its existence, or it crashes if it fails a check. I do think we should try and work with upstream on making ptxas optional. I think we should go ahead and merge (making torchWithRocm temporarily unfree), and keep it that way until ptxas is optional in upstream
