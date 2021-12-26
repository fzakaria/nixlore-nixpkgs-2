From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cffi: disable tests on aarch64-darwin
Date: Sun, 26 Dec 2021 01:40:13 +0000
Message-ID: <152166.rc775185246@nixpkgs.nixlore.dev>
In-Reply-To: <152166.rc775184343@nixpkgs.nixlore.dev>
References: <152166@nixpkgs.nixlore.dev> <152166.rc775184343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152166#discussion_r775185246
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -30,7 +30,9 @@ if isPyPy then null else buildPythonPackage rec {
>    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang
>      "-Wno-unused-command-line-argument -Wno-unreachable-code -Wno-c++11-narrowing";
>  
> -  doCheck = !stdenv.hostPlatform.isMusl;
> +  # Lots of tests fail on aarch64-darwin due to "Cannot allocate write+execute memory":
> +  # * https://cffi.readthedocs.io/en/latest/using.html#callbacks
> +  doCheck = !stdenv.hostPlatform.isMusl && !(stdenv.isDarwin && stdenv.isAarch64);

@angustrau I'm still getting errors with your patch:
```
_________________________ ERROR collecting c/test_c.py _________________________
ImportError while importing test module '/private/tmp/nix-build-python3.9-cffi-1.15.0.drv-0/cffi-1.15.0/c/test_c.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/wcmyw7rvadybk5cdcdd7xghwbzk2p44w-python3-3.9.9/lib/python3.9/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
c/test_c.py:8: in <module>
    from _cffi_backend import *
E   ImportError: dlopen(/nix/store/5f5a625s680i4hll3jd0sx11m3qyvs3i-python3.9-cffi-1.15.0/lib/python3.9/site-packages/_cffi_backend.cpython-39-darwin.so, 0x0002): symbol not found in flat namespace '_ffi_prep_closure'
_____________ ERROR collecting testing/cffi1/test_parse_c_type.py ______________
testing/cffi1/test_parse_c_type.py:74: in <module>
    def fetch_constant_five(p):
cffi/api.py:396: in callback_decorator_wrap
    return self._backend.callback(cdecl, python_callable,
E   MemoryError: Cannot allocate write+execute memory for ffi.callback(). You might be running on a system that prevents this. For more information, see https://cffi.readthedocs.io/en/latest/using.html#callbacks
```
The first error does not happen without your patch.
