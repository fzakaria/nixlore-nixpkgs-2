From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Mon, 13 Jul 2020 18:21:34 +0000
Message-ID: <92997.rc453842887@nixpkgs.nixlore.dev>
In-Reply-To: <92997.patch.7841a59a8bfa@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev> <92997.patch.7841a59a8bfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#discussion_r453842887
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -15,15 +20,23 @@ stdenv.mkDerivation rec {
> [...]
> -  cmakeFlags = [ "-DBUILD_EXAMPLES=false" ];
> +  cmakeFlags = [ "-DBUILD_EXAMPLES=false" ]
> +    ++ lib.optional enablePython "-DBUILD_PYTHON_BINDINGS:bool=true"
> +    ++ lib.optional cudaSupport "-DBUILD_WITH_CUDA:bool=true";
> +
> +  postInstall = lib.optionalString enablePython  ''
> +    mkdir -p $out/${pythonPackages.python.sitePackages}/pyrealsense2
> +    mv $out/lib/*cpython*.so* $out/${pythonPackages.python.sitePackages}

```suggestion
    mv $out/lib/*cpython*.so* $out/${python.sitePackages}
```
