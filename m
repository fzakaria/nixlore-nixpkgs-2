From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Wed, 25 Nov 2020 11:44:17 +0000
Message-ID: <101447.c733657275@nixpkgs.nixlore.dev>
In-Reply-To: <101447@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#issuecomment-733657275
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting:
```
builder for '/nix/store/c3i0kp4fazvi1d783f4pd2szwf0bfs9z-sagedoc-9.2.drv' failed with exit code 1; last 10 log lines:
      import sphinx.util.console
    File "/nix/store/s5x3vm0nshc74crkywlsbrxk161w7lm1-python3.8-sphinx-3.0.3/lib/python3.8/site-packages/sphinx/__init__.py", line 20, in <module>
      from .deprecation import RemovedInNextVersionWarning
    File "/nix/store/s5x3vm0nshc74crkywlsbrxk161w7lm1-python3.8-sphinx-3.0.3/lib/python3.8/site-packages/sphinx/deprecation.py", line 14, in <module>
      from typing import Any, Dict
    File "/nix/store/f57idsla85sxxgl9r5rfdzlgmqz4m0xj-python3.8-typing-3.7.4.3/lib/python3.8/site-packages/typing.py", line 1359, in <module>
      class Callable(extra=collections_abc.Callable, metaclass=CallableMeta):
    File "/nix/store/f57idsla85sxxgl9r5rfdzlgmqz4m0xj-python3.8-typing-3.7.4.3/lib/python3.8/site-packages/typing.py", line 1007, in __new__
      self._abc_registry = extra._abc_registry
  AttributeError: type object 'Callable' has no attribute '_abc_registry'
```
Looks like an incompatible python version.
Afterwards it stalls with: `[1/0/4 built (1 failed)] building sage-tests-9.2 (installCheckPhase): [24 tests, 0.15 s]`.
