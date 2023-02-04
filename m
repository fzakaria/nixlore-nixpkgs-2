From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typer: improve build reliability
Date: Sat, 04 Feb 2023 13:09:58 +0000
Message-ID: <207067.c1416747614@nixpkgs.nixlore.dev>
In-Reply-To: <207067@nixpkgs.nixlore.dev>
References: <207067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207067#issuecomment-1416747614
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about we use `pytest-rerunfailures` instead?
>
> Then we can `--rerun 3` and `--only-rerun ExceptionClass`.

Seems like `pytest-rerunfailures` is missing some propagated build inputs?:
```
python3.10-typer>   File "/nix/store/l84yz1qsb2yavdpibrfgnrlxnpd5i5s6-python3.10-pytest-rerunfailures-10.2/lib/python3.10/site-packages/pytest_rerunfailures.py", line 16, in <module>
python3.10-typer>     from pkg_resources import DistributionNotFound
python3.10-typer> ModuleNotFoundError: No module named 'pkg_resources'
error: builder for '/nix/store/r0njy7w9fsxsnswzlgs9jgx4xhrs301w-python3.10-typer-0.6.1.drv' failed with exit code 1;
       last 10 log lines:
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
       >   File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/assertion/rewrite.py", line 168, in exec_module
       >     exec(co, module.__dict__)
       >   File "/nix/store/l84yz1qsb2yavdpibrfgnrlxnpd5i5s6-python3.10-pytest-rerunfailures-10.2/lib/python3.10/site-packages/pytest_rerunfailures.py", line 16, in <module>
       >     from pkg_resources import DistributionNotFound
       > ModuleNotFoundError: No module named 'pkg_resources'
       For full logs, run 'nix log /nix/store/r0njy7w9fsxsnswzlgs9jgx4xhrs301w-python3.10-typer-0.6.1.drv'.
```
