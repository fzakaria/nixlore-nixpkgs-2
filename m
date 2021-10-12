From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.jupyterlab: 3.1.17 -> 3.1.18
Date: Tue, 12 Oct 2021 07:00:01 +0000
Message-ID: <140927.c940721761@nixpkgs.nixlore.dev>
In-Reply-To: <140927@nixpkgs.nixlore.dev>
References: <140927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140927#issuecomment-940721761
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's missing a dependency:
```
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/pvqmavsnzqp5m9shgkj69gqhrzjlfkgl-python3.9-pyzmq-22.2.1/lib/python3.9/site-packages/zmq/backend/cython/__init__.py", line 6, in <module>
    from . import (
ImportError: cannot import name 'constants' from partially initialized module 'zmq.backend.cython' (most likely due to a circular import) (/nix/store/pvqmavsnzqp5m9shgkj69gqhrzjlfkgl-python3.9-pyzmq-22.2.1/lib/python3.9/site-packages/zmq/backend/cython/__init__.py)
```
