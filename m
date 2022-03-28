From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Mon, 28 Mar 2022 20:33:24 +0000
Message-ID: <165226.rc836825585@nixpkgs.nixlore.dev>
In-Reply-To: <165226.rc835773809@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.rc835773809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r836825585
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -2,39 +2,51 @@
> [...]
> +  jarHash = "sha256-UGiEoTZ17IhLG72FZ18Zb+Ej4T8z9rMIMDUxzSZGZyY=";
> +  skeinJar = callPackage ./skeinjar.nix { inherit pname version jarHash; };
> +
>    disabled = isPy27;
>  
> -  propagatedBuildInputs = with pythonPackages; [ cryptography grpcio grpcio-tools jupyter pytest pyyaml requests jre ];
> +  propagatedBuildInputs = [ cryptography grpcio pyyaml ];
> +  buildInputs = [ pytest jupyter grpcio-tools ];

Tried that before, didn't work.
```
FAILED (errors=13)
Test failed: <unittest.runner.TextTestResult run=13 errors=13 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=13 errors=13 failures=0>
error: builder for '/nix/store/cp7hgpfnqww49xz99227v1x9dan0j3ml-python3.9-skein-0.8.1.drv' failed with exit code 1;
       last 10 log lines:
       >     import pytest
       > ModuleNotFoundError: No module named 'pytest'
       >
       >
       > ----------------------------------------------------------------------
       > Ran 13 tests in 0.001s
       >
       > FAILED (errors=13)
       > Test failed: <unittest.runner.TextTestResult run=13 errors=13 failures=0>
       > error: Test failed: <unittest.runner.TextTestResult run=13 errors=13 failures=0>
       For full logs, run 'nix log /nix/store/cp7hgpfnqww49xz99227v1x9dan0j3ml-python3.9-skein-0.8.1.drv'.
```
skein appears to be calling pytest as part of its build steps
