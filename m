From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Tue, 06 Oct 2020 08:12:27 +0000
Message-ID: <98915.rc500086460@nixpkgs.nixlore.dev>
In-Reply-To: <98915@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r500086460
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

How should Python path looking when cross-compiling a package that relies on native code, both `host` and `build`? We need to find a solution for this so the hook implementing `dontUsePythonCatchConflicts` functions properly in that case as well.
