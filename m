From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Sun, 13 Nov 2022 19:15:47 +0000
Message-ID: <199910.rc1020950610@nixpkgs.nixlore.dev>
In-Reply-To: <199910.patch.ca2679963460@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.patch.ca2679963460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1020950610
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -70,18 +79,35 @@ in buildPythonPackage rec {
> [...]
>    '';
>  
> -  # Copy test script into $out and run the test suite.
> +  # run a smoke test in a temporary directory so that
> +  # a) Python picks up the installed library in $out instead of the build files
> +  # b) we have somewhere to put $HOME so some caching tests work
> +  # c) it doesn't take 6 CPU hours for the full suite
>    checkPhase = ''

Custom `checkPhase`s should begin with `runHook preCheck` and end with `runHook postCheck`, even if those hooks don't exist (yet).
