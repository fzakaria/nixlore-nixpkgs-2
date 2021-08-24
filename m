From: "kennyballou" <kennyballou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pympress|python-gi missing GLIBC
Date: Tue, 24 Aug 2021 16:48:21 +0000
Message-ID: <115576.c904809350@nixpkgs.nixlore.dev>
In-Reply-To: <115576@nixpkgs.nixlore.dev>
References: <115576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115576#issuecomment-904809350
X-GitHub-Login: kennyballou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you can try a different package that uses pycairo. I see pick-colour-picker or hamster.

Both of those confirm it's not local to `pympress`.
```
% nix-shell -p pick-colour-picker
{{nix output elided}}

[nix-shell:~]$ pick-colour-picker
Traceback (most recent call last):
  File "/nix/store/qn1qvcybm33yk3prd55dbvw4qxciga2z-python3.9-pick-colour-picker-unstable-2021-01-19/bin/..pick-colour-picker-wrapped-wrapped", line 6, in <module>
    from pick.__main__ import main
  File "/nix/store/qn1qvcybm33yk3prd55dbvw4qxciga2z-python3.9-pick-colour-picker-unstable-2021-01-19/lib/python3.9/site-packages/pick/__main__.py", line 9, in <module>
    import cairo, math, json, os, codecs, time, subprocess, sys, base64, colorsys
  File "/nix/store/sm286smqrx81yg3plhr2ajgdd05pjhi2-python-environment/lib/python3.8/site-packages/cairo/__init__.py", line 1, in <module>
    from ._cairo import *  # noqa: F401,F403
ModuleNotFoundError: No module named 'cairo._cairo'

[nix-shell:~]$ exit
% nix-shell -p hamster
{{nix output elided}}

[nix-shell:~]$ hamster
Traceback (most recent call last):
  File "/nix/store/1k42nmpbv4d9cysjhy6q6fjpzciwq7c0-hamster-3.0.2/bin/.hamster-wrapped", line 44, in <module>
    from hamster.edit_activity import CustomFactController
  File "/nix/store/1k42nmpbv4d9cysjhy6q6fjpzciwq7c0-hamster-3.0.2/lib/python3.9/site-packages/hamster/edit_activity.py", line 29, in <module>
    from hamster import widgets
  File "/nix/store/1k42nmpbv4d9cysjhy6q6fjpzciwq7c0-hamster-3.0.2/lib/python3.9/site-packages/hamster/widgets/__init__.py", line 26, in <module>
    from hamster.widgets.activityentry import (
  File "/nix/store/1k42nmpbv4d9cysjhy6q6fjpzciwq7c0-hamster-3.0.2/lib/python3.9/site-packages/hamster/widgets/activityentry.py", line 24, in <module>
    import cairo
  File "/nix/store/sm286smqrx81yg3plhr2ajgdd05pjhi2-python-environment/lib/python3.8/site-packages/cairo/__init__.py", line 1, in <module>
    from ._cairo import *  # noqa: F401,F403
ModuleNotFoundError: No module named 'cairo._cairo'
```
Interesting.  Neither elided output contains a derivation for `pycairo` or `cairo`.

I may need to study this some more.  Seeing the `python-environment` line tells me this has something to do with my, likely crazy, overlay setup.
