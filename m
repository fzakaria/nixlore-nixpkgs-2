From: "charlesbaynham" <charlesbaynham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python env: pip behaves as if in a virtualenv when it isn't
Date: Sun, 13 Nov 2022 14:28:00 +0000
Message-ID: <201037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201037
X-GitHub-Login: charlesbaynham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Because of the `sitecustomize` in the python buildEnv, `sys.prefix` and `sys.base_prefix` do not match, causing pip to believe it is in a virtual environment. 

### Steps To Reproduce
Steps to reproduce the behavior:

1. Create a python env with just pip: `nix-shell --pure -p 'python3.withPackages (ps: [ps.pip])'`
2. Ask pip if it's in a virtual environment: `python -c "from pip._internal.utils.virtualenv import _running_under_venv; print(_running_under_venv())"` returns `True`


### Expected behavior
`python -c "from pip._internal.utils.virtualenv import _running_under_venv; print(_running_under_venv())"` returns `False`


### Additional context

The internal pip call in the demonstration above is just a demo - the reason this behaviour is a problem is that pip now refuses to e.g. install packages into user sitepackages directories when user site packages are enabled and pip is used. 

There might be other issues with packages other than pip - this is just an example. 

Here is the code which causes `site.prefix != site.base_prefix`:

https://github.com/NixOS/nixpkgs/blob/16df31b2cd7fd9a7e25ef3a674ded23cf0212f58/pkgs/development/interpreters/python/sitecustomize.py#L24-L39


Possible fix?
-----

I believe altering line 38 to 

```
        sys.prefix = sys.exec_prefix = sys.base_prefix = prefix
```

...should be enough to resolve the problem.

### Notify maintainers

CC: @FRidh 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-47-generic, Ubuntu, 20.04.4 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(gitpod): `"nixpkgs"`
 - nixpkgs: `/home/gitpod/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201037
