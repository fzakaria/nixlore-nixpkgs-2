From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: cudatoolkit is necessary in propagatedBuildInputs when cudaSupport is enabled
Date: Fri, 18 Mar 2022 10:19:04 +0000
Message-ID: <164176.c1072269153@nixpkgs.nixlore.dev>
In-Reply-To: <164176@nixpkgs.nixlore.dev>
References: <164176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164176#issuecomment-1072269153
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, avoid using `nix-shell -p python3.pkgs.mypkg` because it won't always work. It works solely because of the hooks, which for example non-Python packages that are wrapped with `toPythonModule` don't have (to avoid a rebuild), hence why `python.withPackages` should be used.
> 
> I'd like to propose that we make this an officially supported pattern. It's suuuuuper useful. Being able to write nix-shell shebang scripts like
> 
> ```python
> #! /usr/bin/env nix-shell
> #! nix-shell -i python3 -p python3 python3Packages.requests python3Packages.jax ...
> 
> import requests
> ...
> ```
> 
> is just so handy.

Yes, it's handy, but it just won't work unless we start creating some kind of "wrapper" derivations for the packages we declare as Python modules. Furthermore, those hooks are really for a build environment. It's important to distinguish between build and runtime environment. You just don't always want all kinds of environment variables set up in your runtime environment. E.g., if you have a Python package that somehow wants to run another Python executable, which has its own environment, these environment variables become problematic.

Note you can write
```py
$ cat myscript 
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p "python3.withPackages(ps: with ps; [ requests ])"

import requests
print(requests)
```
