From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Wed, 09 Aug 2023 22:33:49 +0000
Message-ID: <244612.c1672265541@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#issuecomment-1672265541
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where is `$python` coming from in the new version? I would have expected it would need to be an argument to `mkDeriv` for that to work? I was thinking we'd need something like

Same as the original draft, e.g.,:
```

nixpkgs-reticulate on  reticulate [?] 
❯ nix-shell --pure -p strace 'rWrapper.override {packages = with rPackages; [(reticulate.overrideAttrs (_: {python = python3.withPackages (ps: with ps; [numpy]);}))];}' --command 'echo "reticulate::py_config()" | R --vanilla'  -I nixpkgs=.

R version 4.3.1 (2023-06-16) -- "Beagle Scouts"
Copyright (C) 2023 The R Foundation for Statistical Computing
Platform: x86_64-pc-linux-gnu (64-bit)

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.

> reticulate::py_config()
python:         /nix/store/sqk3jv48is9979x4qdiily83xiirrpdw-python3-3.10.12-env/bin/python
libpython:      /nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/libpython3.10.so
pythonhome:     /nix/store/sqk3jv48is9979x4qdiily83xiirrpdw-python3-3.10.12-env:/nix/store/sqk3jv48is9979x4qdiily83xiirrpdw-python3-3.10.12-env
version:        3.10.12 (main, Jun  6 2023, 22:43:10) [GCC 12.3.0]
numpy:          /nix/store/sqk3jv48is9979x4qdiily83xiirrpdw-python3-3.10.12-env/lib/python3.10/site-packages/numpy
numpy_version:  1.24.2

NOTE: Python version was forced by RETICULATE_PYTHON
> 
```

> then users can `overrideAttrs` themselves to change the python, for example adding extra packages to the `withPackages`. If this doesn't work (because the recursiveness of the attrSet disappears by the time it gets to the user), I think your idea of a more significant refactor would be necessary.

It certainly doesn't compose, so it doesn't solve the problem of dependencies needing specific python packages availble. It also isn't a fallback now so it is also non-functional in the native state. I'm a bit dubious it's any better than expecting the user to manage RETICULATE_PYTHON.
