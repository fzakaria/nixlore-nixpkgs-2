From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Mon, 31 Oct 2022 20:34:35 +0000
Message-ID: <198093.rc1009847411@nixpkgs.nixlore.dev>
In-Reply-To: <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1009847411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,77 +1,107 @@
> [...]
> +    ])
> +    ++ optional rx3d ([
> +      python3.pkgs.cython
> +      python3.pkgs.numpy
> +    ])
> +    ++ optional stdenv.isDarwin ([
> +      xcbuild
> +    ]));

```suggestion

  nativeBuildInputs = [
    cmake
    bison
    flex
    git
    python3
    python3.pkgs.wheel
    python3.pkgs.setuptools
    python3.pkgs.scikit-build
    python3.pkgs.matplotlib
  ] ++ lib.optional core [
    perl
    gsl
  ] ++ lib.optional usempi [
    python3.pkgs.mpi4py
  ] ++ lib.optional rx3d [
    python3.pkgs.cython
    python3.pkgs.numpy
  ] ++ optional stdenv.isDarwin [
    xcbuild
  ];

```
Why do we need git?
