From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Tue, 15 Nov 2022 19:21:35 +0000
Message-ID: <199910.rc1023176498@nixpkgs.nixlore.dev>
In-Reply-To: <199910.rc1020969807@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.rc1020969807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1023176498
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -70,18 +79,35 @@ in buildPythonPackage rec {
> [...]
> +    fullSuite = runCommand "${pname}-test" {} ''
> +      pushd $(mktemp -d)
> +      # pip and python in $PATH is needed for the test suite to pass fully
> +      PATH=${python.withPackages (p: [ p.numba p.pip ])}/bin:$PATH
> +      HOME=. python -m numba.runtests -m $NIX_BUILD_CORES
> +      popd
> +      touch $out # stop Nix from complaining no output was generated and failing the build
> +    '';

Yeah there's a danger someone will blindly go "yup, `passthru.tests` builds" and not realize that it slightly breaks the normal protocol.
