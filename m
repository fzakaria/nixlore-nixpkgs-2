From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Fri, 26 Mar 2021 21:03:48 +0000
Message-ID: <116570.rc602584894@nixpkgs.nixlore.dev>
In-Reply-To: <116570.rc602452927@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.rc602452927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r602584894
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum_py/default.nix b/pkgs/development/python-modules/plum_py/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  patchPhase = ''
> +    substituteInPlace src/plum/int/flag/_flag.py \
> +      --replace 'if sys.version_info < (3, 7):' 'if True:'
> +  '';
> +
> +  checkInputs = [ pytest baseline ];
> +  checkPhase = "pytest tests";

As I wrote in a comment above, pytestCheckHook (and plain "pytest") don't work in this repo for some reason. It looks like it doesn't set PYTHONPATH correctly:

```
_____________________ ERROR collecting tests/test_bytes.py _____________________
ImportError while importing test module '/build/source/tests/test_bytes.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
E   ModuleNotFoundError: No module named 'tests.test_bytes'
```
