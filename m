From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Tue, 11 Apr 2023 21:21:39 +0000
Message-ID: <225661.rc1163347178@nixpkgs.nixlore.dev>
In-Reply-To: <225661.patch.8fd02ce2c20b@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev> <225661.patch.8fd02ce2c20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1163347178
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -256,6 +256,7 @@ let
>            sed -i 's@include/pybind11@pybind11@g' $src
>          done
>        '' + lib.optionalString cudaSupport ''
> +        export NIX_LDFLAGS+=" -L${backendStdenv.nixpkgsCompatibleLibstdcxx}/lib"

Does the order matter here? I'm assuming `stdenv`'s (undesirable) libstdc++ will also be in `NIX_LDFLAGS` somewhere?
