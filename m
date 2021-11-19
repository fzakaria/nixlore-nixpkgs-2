From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typeguard: 2.12.1 -> 2.13.0
Date: Fri, 19 Nov 2021 23:28:25 +0000
Message-ID: <146705.rc753589959@nixpkgs.nixlore.dev>
In-Reply-To: <146705.rc753589326@nixpkgs.nixlore.dev>
References: <146705@nixpkgs.nixlore.dev> <146705.rc753589326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146705#discussion_r753589959
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typeguard/default.nix b/pkgs/development/python-modules/typeguard/default.nix
> @@ -1,43 +1,58 @@
> [...]
> +    substituteInPlace setup.cfg \
> +      --replace " --cov" ""
>    '';
>  
> -  disabled = pythonOlder "3.3";
> + disabledTestPaths = [
> +    # mypy tests aren't passing with latest mypy
> +    "tests/mypy"

```bash
=================================== FAILURES ===================================
________________________________ test_positive _________________________________
/build/typeguard-2.13.0/tests/mypy/test_type_annotations.py:83: in test_positive
    subprocess.check_call(get_mypy_cmd(POSITIVE_FILE))
/nix/store/fkzla307l4mlcvfyshsrccwl7szihx2z-python3-3.9.6/lib/python3.9/subprocess.py:373: in check_call
    raise CalledProcessError(retcode, cmd)
E   subprocess.CalledProcessError: Command '['mypy', '--strict', 'positive.py']' returned non-zero exit status 1.
----------------------------- Captured stdout call -----------------------------
positive.py:3: error: Cannot find implementation or library stub for module named 'typeguard'
positive.py:3: note: See https://mypy.readthedocs.io/en/latest/running_mypy.html#missing-imports
positive.py:6: error: Untyped decorator makes function "foo" untyped
positive.py:19: error: Returning Any from function declared to return "bool"
positive.py:41: error: Untyped decorator makes function "get_value_checked" untyped
positive.py:50: error: Untyped decorator makes function "create_myclass_checked" untyped
Found 5 errors in 1 file (checked 1 source file)
________________________________ test_negative _________________________________
/build/typeguard-2.13.0/tests/mypy/test_type_annotations.py:96: in test_negative
    raise RuntimeError(
E   RuntimeError: Expected error lines {32, 11, 16, 20, 52, 53, 24, 28, 31} does not match mypy error lines {1, 4, 9, 11, 14, 16, 20, 52, 53, 24, 28}.
=============================== warnings summary ===============================
tests/test_typeguard_py36.py::TestTypeChecker::test_callable
  /nix/store/1vgrfn14nc0dajwfhb6d87hjclcv6l9p-python3.9-typeguard-2.13.0/lib/python3.9/site-packages/typeguard/__init__.py:1009: UserWarning: no code associated -- not typechecking test_typeguard_py36.<test_typeguard_py36.TestTypeChecker.test_callable.<locals>.command object at 0x7ffff6171d00>
    warn('no code associated -- not typechecking {}'.format(function_name(func)))

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=================== 2 failed, 238 passed, 1 warning in 9.24s ===================
error: builder for '/nix/store/x167rqx9zz9f2557j1w7s0j91ia7m756-python3.9-typeguard-2.13.0.drv' failed with exit code 1;
       last 10 log lines:
       > /build/typeguard-2.13.0/tests/mypy/test_type_annotations.py:96: in test_negative
       >     raise RuntimeError(
       > E   RuntimeError: Expected error lines {32, 11, 16, 20, 52, 53, 24, 28, 31} does not match mypy error lines {1, 4, 9, 11, 14, 16, 20, 52, 53, 24, 28}.
       > =============================== warnings summary ===============================
       > tests/test_typeguard_py36.py::TestTypeChecker::test_callable
       >   /nix/store/1vgrfn14nc0dajwfhb6d87hjclcv6l9p-python3.9-typeguard-2.13.0/lib/python3.9/site-packages/typeguard/__init__.py:1009: UserWarning: no code associated -- not typechecking test_typeguard_py36.<test_typeguard_py36.TestTypeChecker.test_callable.<locals>.command object at 0x7ffff6171d00>
       >     warn('no code associated -- not typechecking {}'.format(function_name(func)))
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =================== 2 failed, 238 passed, 1 warning in 9.24s ===================
       For full logs, run 'nix log /nix/store/x167rqx9zz9f2557j1w7s0j91ia7m756-python3.9-typeguard-2.13.0.drv'.
````
