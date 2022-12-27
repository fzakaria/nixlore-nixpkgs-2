From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio2: 2.2.17.0 -> 2.4.6.1
Date: Tue, 27 Dec 2022 22:19:46 +0000
Message-ID: <208013.rc1057939089@nixpkgs.nixlore.dev>
In-Reply-To: <208013.patch.8a02212d0e3f@nixpkgs.nixlore.dev>
References: <208013@nixpkgs.nixlore.dev> <208013.patch.8a02212d0e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208013#discussion_r1057939089
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -52,15 +52,19 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    cmakeFlags = [
> -      "-DOCIO_INSTALL_EXT_PACKAGES=NONE"
> -    ] ++ lib.optional (!pythonBindings) "-DOCIO_BUILD_PYTHON=OFF"
> -      ++ lib.optional (!buildApps) "-DOCIO_BUILD_APPS=OFF";
> +  cmakeFlags = [
> +    "-DOCIO_INSTALL_EXT_PACKAGES=NONE"
> +  ] ++ lib.optional (!pythonBindings) "-DOCIO_BUILD_PYTHON=OFF"

Most tests should work, except for the GPU tests. (see below)

```suggestion

    # GPU test fails with: freeglut (GPU tests): failed to open display ''
    "-DOCIO_BUILD_GPU_TESTS=OFF"
  ] ++ lib.optional (!pythonBindings) "-DOCIO_BUILD_PYTHON=OFF"
```
