From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Thu, 09 Mar 2023 20:24:09 +0000
Message-ID: <218166.rc1131552251@nixpkgs.nixlore.dev>
In-Reply-To: <218166.patch.aacbb6d021d6@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev> <218166.patch.aacbb6d021d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#discussion_r1131552251
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +        with pythonPackages; [
> +          python
> +          pybind11
> +        ]
> +      );
> +
> +    # TODO: OpenCV, whicih also provides python bindings and supports CUDA, adds the cuda
> +    #   redistributable to propagatedBuildInputs. Should we do this here as well?

short answer: no, hopefully not. if you need cuda stuff at runtime the best solution is to [symlink stuff into $out as is done in the jaxlib-bin](https://github.com/NixOS/nixpkgs/blob/28c1aac72e3aef70b8c898ea9c16d5907f9eae22/pkgs/development/python-modules/jaxlib/bin.nix#L112-L118)
