From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Thu, 09 Mar 2023 21:43:39 +0000
Message-ID: <218166.rc1131643465@nixpkgs.nixlore.dev>
In-Reply-To: <218166.rc1131554560@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev> <218166.rc1131554560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#discussion_r1131643465
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix b/pkgs/development/libraries/science/math/tiny-cuda-nn/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +      cuda_nvcc
> +      libcublas
> +      libcusparse
> +      libcusolver
> +    ];
> +  };
> +in
> +  stdenv.mkDerivation (finalAttrs: {

That's what I had done originally because I couldn't figure out how `toPythonModule` was supposed to work. From the docs, I got the impression that libraries or applications which provide python bindings should use the same derivation and apply `toPythonModule` or the like in `python-packages.nix` to create the python version.

I'm open to going back to that, though the non-standard location of the torch bindings also complicated the Python derivation IIRC, so I'm not sure how much cleaner it would be.

Do you have an example of an application which does this? I'd like to make sure they use the same source so there's no drift between the C++ library and torch bindings.
