From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maestral: enable darwin support
Date: Sun, 09 Jul 2023 11:34:10 +0000
Message-ID: <235871.r1520891047@nixpkgs.nixlore.dev>
In-Reply-To: <235871@nixpkgs.nixlore.dev>
References: <235871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235871#pullrequestreview-1520891047
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 235871` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.rubicon-objc
- python310Packages.rubicon-objc.dist
- python311Packages.rubicon-objc
- python311Packages.rubicon-objc.dist

I'm not sure why it tries to build those at all for x86_64-linux, but maybe rubicon-objc needs to have meta.platform set?
```
error: builder for '/nix/store/v8xg3x3a6qq8vvv59nm4fga40q61vzwp-python3.10-rubicon-objc-0.4.6.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/4wr8i3qspiyn11l04r0hfs2h0r7vzl9k-python3.10-rubicon-objc-0.4.6/lib/python3.10/site-packages/rubicon/objc/__init__.py", line 33, in <module>
       >     from . import api, collections, runtime, types
       >   File "/nix/store/4wr8i3qspiyn11l04r0hfs2h0r7vzl9k-python3.10-rubicon-objc-0.4.6/lib/python3.10/site-packages/rubicon/objc/api.py", line 28, in <module>
       >     from .runtime import (
       >   File "/nix/store/4wr8i3qspiyn11l04r0hfs2h0r7vzl9k-python3.10-rubicon-objc-0.4.6/lib/python3.10/site-packages/rubicon/objc/runtime.py", line 115, in <module>
       >     libobjc = load_library("objc")
       >   File "/nix/store/4wr8i3qspiyn11l04r0hfs2h0r7vzl9k-python3.10-rubicon-objc-0.4.6/lib/python3.10/site-packages/rubicon/objc/runtime.py", line 111, in load_library
       >     raise ValueError(f"Library {name!r} not found")
       > ValueError: Library 'objc' not found
       For full logs, run 'nix log /nix/store/v8xg3x3a6qq8vvv59nm4fga40q61vzwp-python3.10-rubicon-objc-0.4.6.drv'.
error: builder for '/nix/store/aw8ym9b19xv8j19rbq5x0144g7z7wn60-python3.11-rubicon-objc-0.4.6.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/8zw1limsxxm51z2spl7589zzz4dix5ik-python3.11-rubicon-objc-0.4.6/lib/python3.11/site-packages/rubicon/objc/__init__.py", line 33, in <module>
       >     from . import api, collections, runtime, types
       >   File "/nix/store/8zw1limsxxm51z2spl7589zzz4dix5ik-python3.11-rubicon-objc-0.4.6/lib/python3.11/site-packages/rubicon/objc/api.py", line 28, in <module>
       >     from .runtime import (
       >   File "/nix/store/8zw1limsxxm51z2spl7589zzz4dix5ik-python3.11-rubicon-objc-0.4.6/lib/python3.11/site-packages/rubicon/objc/runtime.py", line 115, in <module>
       >     libobjc = load_library("objc")
       >               ^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/8zw1limsxxm51z2spl7589zzz4dix5ik-python3.11-rubicon-objc-0.4.6/lib/python3.11/site-packages/rubicon/objc/runtime.py", line 111, in load_library
       >     raise ValueError(f"Library {name!r} not found")
       > ValueError: Library 'objc' not found
       For full logs, run 'nix log /nix/store/aw8ym9b19xv8j19rbq5x0144g7z7wn60-python3.11-rubicon-objc-0.4.6.drv'.
error: 2 dependencies of derivation '/nix/store/cpw48k3g78pkyabvgc778xm1m877iphq-review-shell.drv' failed to build
```
