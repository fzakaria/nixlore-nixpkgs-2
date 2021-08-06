From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell doesn't set PYTHONPATH variable
Date: Fri, 06 Aug 2021 20:18:50 +0000
Message-ID: <132929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132929
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

defult.nix:
```
{ pkgs ? import (builtins.fetchTarball { url = "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixpkgs-21.05-darwin.tar.gz"; }) {} }:

let x = 1;
in pkgs.python39Packages.toml
```
> $ nix-build
> /nix/store/g579085f9m46a3da8ksqd5p4zrk3vv82-python3.9-toml-0.10.2
> echo $PYTHONPATH
> /nix/store/096xl1vmxg7hn19pj8s624rpc7h4gdyp-python3-3.9.4/lib/python3.9/site-packages:/nix/store/bl5hgfds6prn86jn51nqsmnzxmfv7zz7-python3.9-setuptools-54.2.0/lib/python3.9/site-packages:/nix/store/rhz4rqqhafqzlf6y8kjn4122526jlk6z-python3.9-wheel-0.36.2/lib/python3.9/site-packages:/nix/store/nzkr4743j3vavk5qi1l99km5grcw5khj-python3.9-pip-21.0.1/lib/python3.9/site-packages
>
> [nix-shell:~/pro/macpain/dup]$ python3
> Python 3.9.4 (default, Jun  9 2021, 12:36:03)
> [Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
> Type "help", "copyright", "credits" or "license" for more information.
> >>> import toml
> Traceback (most recent call last):
>   File "<stdin>", line 1, in <module>
> ModuleNotFoundError: No module named 'toml'
>
>
```
 uname -a
Darwin Mac-mini.local 20.5.0 Darwin Kernel Version 20.5.0: Sat May  8 05:10:33 PDT 2021; root:xnu-7195.121.3~9/RELEASE_X86_64 x86_64

git log -1  origin/nixpkgs-21.05-darwin
commit b2d256095aeac09f8af6b6c95ab3cf4bc5fd4e6f (origin/nixpkgs-21.05-darwin)

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132929
