From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Mon, 24 Aug 2020 08:10:00 +0000
Message-ID: <95870.c678977352@nixpkgs.nixlore.dev>
In-Reply-To: <95870@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#issuecomment-678977352
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting errors when I run your `script.py` inside tmux, and outside it seems to use gdb in both cases for me. I might be doing something wrong though, I don't normally use tmux.

Error from inside tmux:
```
Traceback (most recent call last):
  File "script.py", line 2, in <module>
    from pwn import *
  File "/nix/store/6n4h8xg2ldknr8909qgg5wl4kmqpm0hh-python3.8-pwntools-4.2.1/lib/python3.8/site-packages/pwn/__init__.py", line 4, in <module>
    from pwn.toplevel import *
  File "/nix/store/6n4h8xg2ldknr8909qgg5wl4kmqpm0hh-python3.8-pwntools-4.2.1/lib/python3.8/site-packages/pwn/toplevel.py", line 20, in <module>
    import pwnlib
  File "/nix/store/6n4h8xg2ldknr8909qgg5wl4kmqpm0hh-python3.8-pwntools-4.2.1/lib/python3.8/site-packages/pwnlib/__init__.py", line 43, in <module>
    importlib.import_module('.%s' % module, 'pwnlib')
  File "/usr/lib/python2.7/importlib/__init__.py", line 37, in import_module
    __import__(name)
  File "/nix/store/6n4h8xg2ldknr8909qgg5wl4kmqpm0hh-python3.8-pwntools-4.2.1/lib/python3.8/site-packages/pwnlib/asm.py", line 58, in <module>
    from pwnlib import shellcraft
  File "/nix/store/6n4h8xg2ldknr8909qgg5wl4kmqpm0hh-python3.8-pwntools-4.2.1/lib/python3.8/site-packages/pwnlib/shellcraft/__init__.py", line 11, in <module>
    from pwnlib import constants
  File "/nix/store/6n4h8xg2ldknr8909qgg5wl4kmqpm0hh-python3.8-pwntools-4.2.1/lib/python3.8/site-packages/pwnlib/constants/__init__.py", line 61, in <module>
    from pwnlib.util import safeeval
  File "/nix/store/6n4h8xg2ldknr8909qgg5wl4kmqpm0hh-python3.8-pwntools-4.2.1/lib/python3.8/site-packages/pwnlib/util/__init__.py", line 12, in <module>
    from pwnlib.util import proc
  File "/nix/store/6n4h8xg2ldknr8909qgg5wl4kmqpm0hh-python3.8-pwntools-4.2.1/lib/python3.8/site-packages/pwnlib/util/proc.py", line 8, in <module>
    import psutil
  File "/nix/store/gafac3s76gmv5qjwilpbfn7ry5pcr30a-python3.8-psutil-5.7.2/lib/python3.8/site-packages/psutil/__init__.py", line 99, in <module>
    from . import _pslinux as _psplatform
  File "/nix/store/gafac3s76gmv5qjwilpbfn7ry5pcr30a-python3.8-psutil-5.7.2/lib/python3.8/site-packages/psutil/_pslinux.py", line 26, in <module>
    from . import _psutil_linux as cext
ImportError: cannot import name _psutil_linux
```
