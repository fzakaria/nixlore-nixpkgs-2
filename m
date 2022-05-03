From: "seasonedfish" <seasonedfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipx: virtual environment symlink points to nix store path instead of nix profile path
Date: Tue, 03 May 2022 18:29:35 +0000
Message-ID: <171429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171429
X-GitHub-Login: seasonedfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you install pipx through Nix and use pipx to install packages, pipx's virtual environment symlink points to the Nix store path instead of the Nix profile path.
```console
[fisher@workshop ~]$ cd .local/pipx/shared/bin
[fisher@workshop bin]$ readlink python3.8
/nix/store/4s37sy0bql8wj1n3iwi0ircj96ydh25g-python3-3.8.13/bin/python3.8
```
The result is that whenever the user upgrades Python and collects garbage using Nix, the symlink will be invalid.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install pipx using Nix
2. Install packages using pipx
3. Upgrade Python using Nix, collect garbage
4. Try to run packages installed using pipx

### Expected behavior
The virtual environment symlink should point to the Nix profile path. Using `venv` by itself yields the correct behavior:
```console
[fisher@workshop /tmp]$ python3 -m venv .venv
[fisher@workshop /tmp]$ cd .venv/bin
[fisher@workshop bin]$ readlink python3
/Users/fisher/.nix-profile/bin/python3
```

### Additional context
If I may speculate, this seems to be a Nix packaging issue. On creating a venv, pipx [uses the DEFAULT_PYTHON variable](https://github.com/pypa/pipx/blob/bc7dd03c4d872c443257685109a650ec3d524814/src/pipx/shared_libs.py#L46), which [is set to the output of `sys.executable`](https://github.com/pypa/pipx/blob/bc7dd03c4d872c443257685109a650ec3d524814/src/pipx/interpreter.py#L77). 

Running `sys.executable` from a REPL gives me the correct result.
```
[fisher@workshop bin]$ python3
Python 3.8.13 (default, Apr 15 2022, 15:21:31)
[Clang 11.1.0 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import sys
>>> sys.executable
'/Users/fisher/.nix-profile/bin/python3'
``` 

### Notify maintainers
@yshym

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(fisher): `"home-manager, nixpkgs-22.05pre373991.b283b64580d"`
 - nixpkgs: `/Users/fisher/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171429
