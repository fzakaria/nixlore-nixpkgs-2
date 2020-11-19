From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Thu, 19 Nov 2020 20:00:37 +0000
Message-ID: <98915.rc527162097@nixpkgs.nixlore.dev>
In-Reply-To: <98915.rc500086460@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.rc500086460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r527162097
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

Disabled the check for now in 27d3a18ac7d34b66a14b634cb785e8c8caef024b.
