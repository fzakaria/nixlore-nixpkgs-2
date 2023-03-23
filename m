From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 05:14:43 +0000
Message-ID: <222273.rc1145688098@nixpkgs.nixlore.dev>
In-Reply-To: <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.patch.632cff6fcef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1145688098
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

NOTE: this makes `torchWithRocm` effectively unfree. After a more careful look, I think triton doesn't really need ptxas or the rest of cuda during the build after all. In fact, I think they only use the `ptxas` binary and only at run-time.

We can (later) find other means to expose ptxas to triton, without introducing cuda_nvcc dependency to triton
