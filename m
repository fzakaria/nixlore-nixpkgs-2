From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Thu, 10 Nov 2022 14:58:34 +0000
Message-ID: <199910.rc1019243813@nixpkgs.nixlore.dev>
In-Reply-To: <199910.patch.ca2679963460@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.patch.ca2679963460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1019243813
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -70,18 +75,35 @@ in buildPythonPackage rec {
> [...]
> -
>    pythonImportsCheck = [
>      "numba"
>    ];
>  
> +  passthru.tests = {
> +    # CONTRIBUTOR NOTE: numba also contains CUDA tests, though these cannot be run in
> +    # this sandbox environment. Consider running similar commands to below outside the

commands similar to the below?
