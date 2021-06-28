From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxp: 1.7.2 -> 1.9.2
Date: Mon, 28 Jun 2021 18:29:33 +0000
Message-ID: <128525.c869919040@nixpkgs.nixlore.dev>
In-Reply-To: <128525@nixpkgs.nixlore.dev>
References: <128525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128525#issuecomment-869919040
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks for me when starting it like this:
```
→ ./result/bin/tmuxp                                                                                                            [da2d5493f69]
Traceback (most recent call last):
  File "/nix/store/hwizfgvhgmg79hmdd4qqcxynq2dbnmhj-tmuxp-1.9.2/bin/.tmuxp-wrapped", line 6, in <module>
    from tmuxp import cli
  File "/nix/store/hwizfgvhgmg79hmdd4qqcxynq2dbnmhj-tmuxp-1.9.2/lib/python2.7/site-packages/tmuxp/__init__.py", line 11, in <module>
    from . import cli, config, util
  File "/nix/store/hwizfgvhgmg79hmdd4qqcxynq2dbnmhj-tmuxp-1.9.2/lib/python2.7/site-packages/tmuxp/cli.py", line 17, in <module>
    from libtmux import __version__ as libtmux_version
  File "/nix/store/3j43d1lmk0s6l813j8k1754jv8slyljl-python2.7-libtmux-0.10.1/lib/python2.7/site-packages/libtmux/__init__.py", line 12, in <module>
    from .pane import Pane
  File "/nix/store/3j43d1lmk0s6l813j8k1754jv8slyljl-python2.7-libtmux-0.10.1/lib/python2.7/site-packages/libtmux/pane.py", line 11, in <module>
    from .common import TmuxMappingObject, TmuxRelationalObject
  File "/nix/store/3j43d1lmk0s6l813j8k1754jv8slyljl-python2.7-libtmux-0.10.1/lib/python2.7/site-packages/libtmux/common.py", line 17, in <module>
    from ._compat import MutableMapping, console_to_str, str_from_console
  File "/nix/store/3j43d1lmk0s6l813j8k1754jv8slyljl-python2.7-libtmux-0.10.1/lib/python2.7/site-packages/libtmux/_compat.py", line 4, in <module>
    from collections.abc import MutableMapping
ImportError: No module named abc
```
