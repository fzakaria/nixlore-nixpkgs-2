From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flax: missing runtime dependency
Date: Fri, 06 Jan 2023 20:01:57 +0000
Message-ID: <209366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209366
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In python, `flax.linen` can not be imported due to `ModuleNotFoundError: No module named 'yaml'`. Adding `pyyaml` to the python environment fixes the issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a `python.withPackages` containing `flax`.
2. Run IPython and import `flax`
3. Observe the failure

### Expected behavior
Flax should have pyyaml in the propagatedBuildInputs. 

Looking at [setup.py of flax](https://github.com/google/flax/blob/main/setup.py), more dependencies might be missing:
```python
install_requires = [
    "numpy>=1.12",
    "jax>=0.3.16",
    "matplotlib",  # only needed for tensorboard export
    "msgpack",
    "optax",
    "orbax",
    "tensorstore",
    "rich>=11.1",
    "typing_extensions>=4.1.1",
    "PyYAML>=5.4.1",
]
```
vs
```nix
propagatedBuildInputs = [
    jax
    matplotlib
    msgpack
    numpy
    optax
    rich
  ];
```

### Notify maintainers
@ndl 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                                                                                                                      
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/c7kyh9x7vkbc2vx3l2rkj8xlfn952448-nix-info
copying path '/nix/store/c7kyh9x7vkbc2vx3l2rkj8xlfn952448-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(maverick): `"nixgl, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/evilmav/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209366
