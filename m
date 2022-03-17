From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: cudatoolkit is necessary in propagatedBuildInputs when cudaSupport is enabled
Date: Thu, 17 Mar 2022 20:01:02 +0000
Message-ID: <164176.c1071326290@nixpkgs.nixlore.dev>
In-Reply-To: <164176@nixpkgs.nixlore.dev>
References: <164176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164176#issuecomment-1071326290
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, avoid using `nix-shell -p python3.pkgs.mypkg` because it won't always work. It works solely because of the hooks, which for example non-Python packages that are wrapped with `toPythonModule` don't have (to avoid a rebuild), hence why `python.withPackages` should be used.

I'd like to propose that we make this an officially supported pattern. It's suuuuuper useful. Being able to write nix-shell shebang scripts like
```python
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p python3 python3Packages.requests python3Packages.jax ...

import requests
...
```
is just so handy.
