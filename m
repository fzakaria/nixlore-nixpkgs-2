From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Tue, 08 Nov 2022 01:11:27 +0000
Message-ID: <199910.rc1016047909@nixpkgs.nixlore.dev>
In-Reply-To: <199910.patch.ca2679963460@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.patch.ca2679963460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1016047909
X-GitHub-Login: SomeoneSerge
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

Btw, are these the tests you mentioned are super expensive to compute? If so, we should move them to `passthru.tests` and limit the `checkPhase` to something that is reasonably cheap to run often
