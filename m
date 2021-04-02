From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cirq: 0.9.1 -> 0.10.0
Date: Fri, 02 Apr 2021 19:28:27 +0000
Message-ID: <118352.rc606385573@nixpkgs.nixlore.dev>
In-Reply-To: <118352.rc606384041@nixpkgs.nixlore.dev>
References: <118352@nixpkgs.nixlore.dev> <118352.rc606384041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118352#discussion_r606385573
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq/default.nix b/pkgs/development/python-modules/cirq/default.nix
> @@ -27,50 +28,44 @@
> [...]
>      sortedcontainers
>      sympy
> +    tqdm
>      typing-extensions
>    ];
>  
> -  doCheck = true;
>    # pythonImportsCheck = [ "cirq" "cirq.Circuit" ];  # cirq's importlib hook doesn't work here

Nope, just tried it now.
```
Check whether the following modules can be imported: cirq cirq.Circuit
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/5kznrncnp9v828a7i723j72bh9wkbkg7-python3-3.8.8/lib/python3.8/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
  File "<frozen importlib._bootstrap>", line 991, in _find_and_load
  File "<frozen importlib._bootstrap>", line 975, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 671, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 783, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/kcfdn8fg28np26ch2d1qdkj8cf7lz57n-python3.8-cirq-0.10.0/lib/python3.8/site-packages/cirq/__init__.py", line 15, in <module>
    from cirq import _import
  File "/nix/store/kcfdn8fg28np26ch2d1qdkj8cf7lz57n-python3.8-cirq-0.10.0/lib/python3.8/site-packages/cirq/_import.py", line 25, in <module>
    class InstrumentedFinder(importlib.abc.MetaPathFinder):
AttributeError: module 'importlib' has no attribute 'abc'
```
