From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: unbreak on aarch64-darwin
Date: Tue, 05 Jul 2022 08:37:01 +0000
Message-ID: <176153.rc913536906@nixpkgs.nixlore.dev>
In-Reply-To: <176153.rc913083368@nixpkgs.nixlore.dev>
References: <176153@nixpkgs.nixlore.dev> <176153.rc913083368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176153#discussion_r913536906
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
> @@ -34,8 +34,10 @@ buildPythonPackage rec {
>    checkInputs = [
>      aiohttp
>      pytestCheckHook
> -    pyopenssl
>      psutil
> +  ] ++ lib.optionals (!(stdenv.isDarwin && stdenv.isAarch64)) [
> +    # test dependency which is broken on aarch64-darwin
> +    pyopenssl

The project is compiled with cython, my attempt to run coverage on .pyx files failed with the error, no time to debug it.

```bash
$ cat .coveragerc
[run]
plugins = Cython.Coverage

$ pip install -e .[dev]
$ pip install coverage
$ coverage --version
Coverage.py, version 6.4.1 with C extension
Full documentation is at https://coverage.readthedocs.io

$ make debug
$ PYTHON="coverage run" make test
$ coverage report

No source for code: '/Projects/uvloop/stringsource'.
```
