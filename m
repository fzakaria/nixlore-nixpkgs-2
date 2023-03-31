From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Fri, 31 Mar 2023 17:54:32 +0000
Message-ID: <223664.c1492379972@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1492379972
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the hindsight, the way we (I) handled libstdc++ in https://github.com/NixOS/nixpkgs/pull/218265 was very much a mistake and we should remember it, because the failure is rather nasty: I just `isort`-ed inputs in a project I'm working on and suddenly I get libstdc++ errors:
```bash
unet-corresp/notebooks on  master [$!?] via 🐍 v3.10.10 via ❄️  impure (nix-shell-env) took 2s
❯ python 2023-03-29.py
Traceback (most recent call last):
  File "/home/ss/Sources/unet-corresp/notebooks/2023-03-29.py", line 21, in <module>
    import zmq
  File "/nix/store/rjdykq4lhq711y7gbidap60754ma5wmc-python3-3.10.10-env/lib/python3.10/site-packages/zmq/__init__.py", line 103, in <module>
    from zmq import backend
  File "/nix/store/rjdykq4lhq711y7gbidap60754ma5wmc-python3-3.10.10-env/lib/python3.10/site-packages/zmq/backend/__init__.py", line 31, in <module>
    raise original_error from None
  File "/nix/store/rjdykq4lhq711y7gbidap60754ma5wmc-python3-3.10.10-env/lib/python3.10/site-packages/zmq/backend/__init__.py", line 26, in <module>
    _ns = select_backend(first)
  File "/nix/store/rjdykq4lhq711y7gbidap60754ma5wmc-python3-3.10.10-env/lib/python3.10/site-packages/zmq/backend/select.py", line 31, in select_backend
    mod = import_module(name)
  File "/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/rjdykq4lhq711y7gbidap60754ma5wmc-python3-3.10.10-env/lib/python3.10/site-packages/zmq/backend/cython/__init__.py", line 6, in <module>
    from . import (
ImportError: /nix/store/205vsmbfhq1q2vhgskpqyymqvba4mscp-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/j4jznffk0l87frb77llh0ap3j0zahl5b-zeromq-4.3.4/lib/libzmq.so.5)
```
Moving `import zmq` back up above `import torch` "fixes" the symptom:)

- [x] The current PR fixes these failures (I'll confirm when rebuilds are over)
