From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ml-dtypes: unpin build dependencies
Date: Sat, 19 Aug 2023 23:17:23 +0000
Message-ID: <250261.rc1299278306@nixpkgs.nixlore.dev>
In-Reply-To: <250261.patch.5b7aa076a5f1@nixpkgs.nixlore.dev>
References: <250261@nixpkgs.nixlore.dev> <250261.patch.5b7aa076a5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250261#discussion_r1299278306
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
> @@ -27,9 +29,18 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'numpy~=' 'numpy>=' \
> +      --replace 'pybind11~=' 'pybind11>=' \
> +      --replace 'setuptools~=' 'setuptools>='
> +  '';

why is this necessary/an improvement? in other words, if it ain't broke why fix it?
