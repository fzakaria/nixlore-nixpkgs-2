From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Mon, 21 Dec 2020 08:14:00 +0000
Message-ID: <107286.c748835231@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-748835231
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 107286` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 3 packages failed to build:
> 1 package built:
>
> ```
>     return _bootstrap._gcd_import(name[level:], package, level)
> test_on_funcs_ida.py:16: in <module>
>     from scikits.odes.sundials.ida import StatusEnumIDA
> E   ImportError: dlopen(/nix/store/zckarm9nvz67fgg08w41b00nlf381ih3-python3.8-scikits.odes-2.6.1/lib/python3.8/site-packages/scikits/odes/sundials/ida.cpython-38-darwin.so, 2): Library not loaded: /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib/libsundials_ida.5.dylib
> E     Referenced from: /nix/store/zckarm9nvz67fgg08w41b00nlf381ih3-python3.8-scikits.odes-2.6.1/lib/python3.8/site-packages/scikits/odes/sundials/ida.cpython-38-darwin.so
> E     Reason: image not found
> _______________ ERROR collecting test_user_return_vals_cvode.py ________________
> ImportError while importing test module '/nix/store/zckarm9nvz67fgg08w41b00nlf381ih3-python3.8-scikits.odes-2.6.1/lib/python3.8/site-packages/scikits/odes/tests/test_user_return_vals_cvode.py'.
> Hint: make sure your test modules/packages have valid Python names.
> Traceback:
> /nix/store/c56kq0k3f3rdgkj3s1z5hw0j4ack9gdg-python3-3.8.6/lib/python3.8/importlib/__init__.py:127: in import_module
>     return _bootstrap._gcd_import(name[level:], package, level)
> test_user_return_vals_cvode.py:5: in <module>
>     from ..sundials.cvode import StatusEnum
> E   ImportError: dlopen(/nix/store/zckarm9nvz67fgg08w41b00nlf381ih3-python3.8-scikits.odes-2.6.1/lib/python3.8/site-packages/scikits/odes/sundials/cvode.cpython-38-darwin.so, 2): Library not loaded: /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib/libsundials_cvode.5.dylib
> E     Referenced from: /nix/store/zckarm9nvz67fgg08w41b00nlf381ih3-python3.8-scikits.odes-2.6.1/lib/python3.8/site-packages/scikits/odes/sundials/cvode.cpython-38-darwin.so
> E     Reason: image not found
> ________________ ERROR collecting test_user_return_vals_ida.py _________________
> ImportError while importing test module '/nix/store/zckarm9nvz67fgg08w41b00nlf381ih3-python3.8-scikits.odes-2.6.1/lib/python3.8/site-packages/scikits/odes/tests/test_user_return_vals_ida.py'.
> Hint: make sure your test modules/packages have valid Python names.
> Traceback:
> /nix/store/c56kq0k3f3rdgkj3s1z5hw0j4ack9gdg-python3-3.8.6/lib/python3.8/importlib/__init__.py:127: in import_module
>     return _bootstrap._gcd_import(name[level:], package, level)
> test_user_return_vals_ida.py:5: in <module>
>     from ..sundials.ida import StatusEnumIDA
> E   ImportError: dlopen(/nix/store/zckarm9nvz67fgg08w41b00nlf381ih3-python3.8-scikits.odes-2.6.1/lib/python3.8/site-packages/scikits/odes/sundials/ida.cpython-38-darwin.so, 2): Library not loaded: /nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1//nix/store/3gmnpv60l1qnvkgh6hd4fis7pqd644q7-sundials-5.6.1/lib/libsundials_ida.5.dylib
> E     Referenced from: /nix/store/zckarm9nvz67fgg08w41b00nlf381ih3-python3.8-scikits.odes-2.6.1/lib/python3.8/site-packages/scikits/odes/sundials/ida.cpython-38-darwin.so
> E     Reason: image not found
> =========================== short test summary info ============================
> ERROR test_dae.py
> ERROR test_odeint.py
> ERROR test_on_funcs.py
> ERROR test_on_funcs_ida.py
> ERROR test_user_return_vals_cvode.py
> ERROR test_user_return_vals_ida.p
> ```
cc @flokli per https://github.com/bmcage/odes/issues/107#issuecomment-526141373 / https://github.com/LLNL/sundials/pull/19 ?
