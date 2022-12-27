From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio2: 2.2.17.0 -> 2.4.6.1
Date: Tue, 27 Dec 2022 22:24:12 +0000
Message-ID: <208013.rc1057942571@nixpkgs.nixlore.dev>
In-Reply-To: <208013.patch.8a02212d0e3f@nixpkgs.nixlore.dev>
References: <208013@nixpkgs.nixlore.dev> <208013.patch.8a02212d0e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208013#discussion_r1057942571
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -52,15 +52,19 @@ stdenv.mkDerivation rec {
> [...]
> -      ++ lib.optional (!buildApps) "-DOCIO_BUILD_APPS=OFF";
> +  cmakeFlags = [
> +    "-DOCIO_INSTALL_EXT_PACKAGES=NONE"
> +  ] ++ lib.optional (!pythonBindings) "-DOCIO_BUILD_PYTHON=OFF"
> +    ++ lib.optional (!buildApps) "-DOCIO_BUILD_APPS=OFF";
>  
>    # TODO Investigate this: Python and GPU tests fail to load libOpenColorIO.so.2.0
>    # doCheck = true;

```suggestion
  doCheck = true;
  # numpy enables many more tests, increases coverage
  checkInputs = lib.optionals pythonBindings [ python3Packages.numpy ];
```
