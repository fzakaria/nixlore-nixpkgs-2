From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Wed, 11 May 2022 11:52:37 +0000
Message-ID: <171959.rc870207266@nixpkgs.nixlore.dev>
In-Reply-To: <171959.rc869750953@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.rc869750953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r870207266
X-GitHub-Login: cpcloud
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

I'm not sure I follow what the concern is. Are you questioning adding CUDA support at all, or is there a different approach you'd like me to take here?
