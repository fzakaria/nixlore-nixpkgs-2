From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Tue, 10 May 2022 23:24:48 +0000
Message-ID: <171959.rc869750953@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.fc03f7f6cad9@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.fc03f7f6cad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r869750953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -35,7 +36,8 @@ buildPythonPackage rec {
>    sourceRoot = "apache-arrow-${version}/python";
>  
>    nativeBuildInputs = [ cmake cython pkg-config setuptools-scm ];
> -  propagatedBuildInputs = [ numpy six cloudpickle scipy fsspec cffi ];
> +  propagatedBuildInputs = [ numpy six cloudpickle scipy fsspec cffi ]
> +    ++ lib.optionals _arrow-cpp.cudaSupport [ numba ];

I don't like that. If we have pyarrow with and without cuda support in a python env things will break in strange and mysterious ways.
