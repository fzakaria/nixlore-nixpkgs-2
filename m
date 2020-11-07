From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Sat, 07 Nov 2020 10:33:44 +0000
Message-ID: <98915.rc519162858@nixpkgs.nixlore.dev>
In-Reply-To: <98915.rc500086460@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.rc500086460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r519162858
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -52,6 +54,9 @@ buildPythonPackage rec {
>      py.test --disable-pytest-warnings tests
>    '';
>  
> +  # False positive due to both build and host cffi on PYTHONPATH
> +  dontUsePythonCatchConflicts = true;

We probably need two different `PYTHONPATH`s. Until that is solved, we could exclude this hook (see `mk-python-derivation.nix`) when cross-compiling.
