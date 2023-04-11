From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 11 Apr 2023 20:53:57 +0000
Message-ID: <221652.rc1163321346@nixpkgs.nixlore.dev>
In-Reply-To: <221652.patch.b73d050aa7ec@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.patch.b73d050aa7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1163321346
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -14,13 +15,18 @@
>  , requests
>  , setuptools
>  , typing-extensions
> +, sympy
> +, jinja2
> +, networkx
> +, filelock
> +, triton-bin

H'm... it seems that other derivations (e.g. torchvision-bin) do it this way as well. Nonetheless, I'd rather declare the formal parameter with the source-build's name. I.e. I'd take `openai-triton`, but pass `openai-triton-bin` in the `callPackage`. This way the overrides to `torch` and `torch-bin` look exactly the same and I don't have to guess which naming scheme to use

Feel free to ignore this comment though
