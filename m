From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.altair installs, but is not usable
Date: Sat, 05 Aug 2023 04:42:25 +0000
Message-ID: <247274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247274
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Altair installs as an R library, but can't produce plots, because the underlying python library is not found.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a dev shell with R and rPackages.altair
2. run R, load library
3. try to reproduce one of the figures from the [vignette](https://vegawidget.github.io/altair/articles/altair.html)

### Expected behavior
Plot without errors.

### Screenshots

```R
library(altair)
alt$Chart()
#> Error: Python module altair was not found.
#> 
#> Detected Python configuration:
```


### Additional context

Python was found because I was using radian:

```R 
reticulate::py_config()
#> python:         /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/bin/python3.10
#> libpython:      /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/libpython3.10.so.1.0
#> pythonhome:     /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12:/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12
#> version:        3.10.12 (main, Jun  6 2023, 22:43:10) [GCC 12.3.0]
#> numpy:           [NOT FOUND]
#> altair:         [NOT FOUND]
```

In regular R console, even Python is missing, which is strange because altair depends on reticulate, which _should_ depend on python.

We also have a related conversation with @cfhammill about that, and how reticulate doesn't find the right python lib:
https://functional.cafe/@kupac/110826277110844252

### Notify maintainers

@jbedo can you take a look at this?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.29, NixOS, 23.05 (Stoat), 23.05.20230520.3005f20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247274
