From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Mon, 14 Nov 2022 22:13:29 +0000
Message-ID: <199910.rc1022117164@nixpkgs.nixlore.dev>
In-Reply-To: <199910.rc1020969807@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.rc1020969807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1022117164
X-GitHub-Login: tpwrules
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

The manual says about `passthru.tests` "An attribute set with tests as values. A test is a derivation that builds when the test passes and fails to build otherwise.". So it should be left as-is where building it runs the test.
