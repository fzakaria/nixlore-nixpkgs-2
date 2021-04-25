From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writers.writePython3: created script fails to run on MacOS
Date: Sun, 25 Apr 2021 22:43:27 +0000
Message-ID: <93609.c826401782@nixpkgs.nixlore.dev>
In-Reply-To: <93609@nixpkgs.nixlore.dev>
References: <93609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93609#issuecomment-826401782
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue for me. How to reproduce:

1. Create `shell.nix`
```nix
let
  pkgs = import <nixpkgs> {};
  python39 = pkgs.python39.withPackages(ps: [ ps.pip ]);
in pkgs.mkShell {
  buildInputs = [ python39 ];
  shellHook = ''
    export PIP_PREFIX="$(pwd)/.build/pip"
    export PYTHONPATH="$(pwd):$(pwd)/.build/pip/lib/python3.9/site-packages:$PYTHONPATH"
    export PATH="$(pwd)/.build/pip/bin:$PATH"
  '';
}
```
2. Try to install and run ipython in the nix-shell (or any other executable python library)
```sh
[nix-shell:~/my-project]$ pip install ipython

# Now, after installing ipython, let's try to execute it
[nix-shell:~/my-project]$ ipython

# /Users/tobias/my-project/.build/pip/bin/ipython: line 3: import: command not found
# /Users/tobias/my-project/.build/pip/bin/ipython: line 4: import: command not found
# from: can't read /var/mail/IPython
# /Users/tobias/my-project/.build/pip/bin/ipython: line 7: syntax error near unexpected token `('
# /Users/tobias/my-project/.build/pip/bin/ipython: line 7: `    sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', '', sys.argv[0])'
```
Looking inside `.build/pip/bin/ipython`, I see this:
```py
#!/nix/store/i46k148mi830riq4wxh49ki8qmq0731k-python3-3.9.2-env/bin/python3.9
# -*- coding: utf-8 -*-
import re
import sys
from IPython import start_ipython
if __name__ == '__main__':
    sys.argv[0] = re.sub(r'(-script\.pyw|\.exe)?$', '', sys.argv[0])
    sys.exit(start_ipython())
```
