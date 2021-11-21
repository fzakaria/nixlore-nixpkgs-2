From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cozy: fix dependency name
Date: Sun, 21 Nov 2021 20:14:24 +0000
Message-ID: <146799.c974887992@nixpkgs.nixlore.dev>
In-Reply-To: <146799@nixpkgs.nixlore.dev>
References: <146799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146799#issuecomment-974887992
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to run due to module name mismatch?
>
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-146799]$ ./results/python38Packages.cozy/bin/cozy
> Traceback (most recent call last):
>   File "/nix/store/r90d25xmkkpxx91gvfd42z2ax3d44xi0-python3.8-cozy-2.0a1/bin/.cozy-wrapped", line 6, in <module>
>     from cozy.main import run
>   File "/nix/store/sjmk33x0n4sifz7abj821if8qkid0mdd-python3.9-cozy-2.0a1/lib/python3.9/site-packages/cozy/main.py", line 22, in <module>
>     from cozy import synthesis
>   File "/nix/store/sjmk33x0n4sifz7abj821if8qkid0mdd-python3.9-cozy-2.0a1/lib/python3.9/site-packages/cozy/synthesis/__init__.py", line 1, in <module>
>     from .impls import Implementation, construct_initial_implementation
>   File "/nix/store/sjmk33x0n4sifz7abj821if8qkid0mdd-python3.9-cozy-2.0a1/lib/python3.9/site-packages/cozy/synthesis/impls.py", line 12, in <module>
>     import igraph
>   File "/nix/store/fy6zyak65vcx73z2snyx4acz5j47485y-python3.9-igraph-0.9.8/lib/python3.9/site-packages/igraph/__init__.py", line 26, in <module>
>     from igraph._igraph import (
> ModuleNotFoundError: No module named 'igraph._igraph'
> ```
I don't get that error, hmm. It looks really weird that it's importing the python3.9 library from the python3.8 main...
