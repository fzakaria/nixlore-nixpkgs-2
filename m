From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MacOS: Python shebang issue
Date: Sat, 15 May 2021 15:39:16 +0000
Message-ID: <123067.c841681368@nixpkgs.nixlore.dev>
In-Reply-To: <123067@nixpkgs.nixlore.dev>
References: <123067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123067#issuecomment-841681368
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more investegation:
```sh
[nix-shell]$ which pip
```
```
/nix/store/i46k148mi830riq4wxh49ki8qmq0731k-python3-3.9.2-env/bin/pip
```

Looking at our pip executable (which is also a wrapped shell script):
```
[nix-shell]$ cat /nix/store/i46k148mi830riq4wxh49ki8qmq0731k-python3-3.9.2-env/bin/pip
```
```sh
#! /nix/store/ra8yvijdfjcs5f66b99gdjn86gparrbz-bash-4.4-p23/bin/bash -e
export NIX_PYTHONPREFIX='/nix/store/i46k148mi830riq4wxh49ki8qmq0731k-python3-3.9.2-env'
export NIX_PYTHONEXECUTABLE='/nix/store/i46k148mi830riq4wxh49ki8qmq0731k-python3-3.9.2-env/bin/python3.9'
export NIX_PYTHONPATH='/nix/store/i46k148mi830riq4wxh49ki8qmq0731k-python3-3.9.2-env/lib/python3.9/site-packages'
export PYTHONNOUSERSITE='true'
exec "/nix/store/ccm6jcg1il8wdshiavrbc65p3s6i8rbl-python3.9-pip-21.0.1/bin/pip"  "$@"
```

---

What happens if we try to modify `NIX_PYTHONEXECUTABLE`?
```sh
# ...
export NIX_PYTHONEXECUTABLE='this-is-a-test'
# ...
```
... and then reinstall ipython:
```
[nix-shell]$ rm -rf _build && pip install -q ipython && cat _build/pip/bin/ipython
```
```py
#!this-is-a-test
# -*- coding: utf-8 -*-
import re
import sys
from IPython import start_ipython
if __name__ == '__main__':
    sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', '', sys.argv[0])
    sys.exit(start_ipython())
```

So it seems like `NIX_PYTHONEXECUTABLE` decides what the shebang will look like when pip generates executable python scripts.
