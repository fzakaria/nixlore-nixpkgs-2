From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Thu, 12 May 2022 15:43:30 +0000
Message-ID: <171959.rc871543110@nixpkgs.nixlore.dev>
In-Reply-To: <171959.rc869750953@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.rc869750953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r871543110
X-GitHub-Login: SomeoneSerge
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

IIUC, the `PYARROW_WITH_CUDA=1` bit actually affects the build output, so I'd agree with Sandro:

You can add a `cudaSupport ? config.cudaSupport or false` argument to `pyarrow` and add a consistency check: `assert cudaSupport -> _arrow-cpp.cudaSupport;`
