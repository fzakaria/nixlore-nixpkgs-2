From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Tue, 08 Nov 2022 02:04:01 +0000
Message-ID: <199910.rc1016073062@nixpkgs.nixlore.dev>
In-Reply-To: <199910.rc1016047909@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.rc1016047909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1016073062
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -70,14 +70,15 @@ in buildPythonPackage rec {
> [...]
>  
> -  # Copy test script into $out and run the test suite.
> +  # run the test suite in a temporary directory so
> +  # a) Python picks up the installed library in $out instead of the build files
> +  # b) we have somewhere to put $HOME so some caching tests work
>    checkPhase = ''
> -    ${python.interpreter} -m numba.runtests
> +    pushd $(mktemp -d)

Yes, they are 30-40 mins in real time on my 12 core system so not easy but not horrendous. We could select some subset of the tests to run there but I don't really know which would be most representative.

Alternately, we could simply rely on the `pythonImportsCheck` like we have been. What would moving to `passthru.tests` look like? Just a `runCommand`?
