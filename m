From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tern: 2.9.1 -> 2.10.0
Date: Mon, 18 Apr 2022 11:26:47 +0000
Message-ID: <168750.c1101328463@nixpkgs.nixlore.dev>
In-Reply-To: <168750@nixpkgs.nixlore.dev>
References: <168750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168750#issuecomment-1101328463
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runtime failure for Python 3.10:
```
[nix-shell:~/.cache/nixpkgs-review/pr-168750]$ ./results/python310Packages.tern/bin/tern
Traceback (most recent call last):
  File "/nix/store/2l8cp7m9h4aiis1sx0c3fggp1sh2awvz-python3.10-tern-2.10.0/bin/.tern-wrapped", line 6, in <module>
    from tern.__main__ import main
  File "/nix/store/kb0i0k3g23wg5cyw2h3y4la588h0i3cz-python3.9-tern-2.10.0/lib/python3.9/site-packages/tern/__main__.py", line 17, in <module>
    from tern.utils import cache
  File "/nix/store/kb0i0k3g23wg5cyw2h3y4la588h0i3cz-python3.9-tern-2.10.0/lib/python3.9/site-packages/tern/utils/cache.py", line 27, in <module>
    from tern.utils import rootfs
  File "/nix/store/kb0i0k3g23wg5cyw2h3y4la588h0i3cz-python3.9-tern-2.10.0/lib/python3.9/site-packages/tern/utils/rootfs.py", line 17, in<module>
    from tern.utils import general
  File "/nix/store/kb0i0k3g23wg5cyw2h3y4la588h0i3cz-python3.9-tern-2.10.0/lib/python3.9/site-packages/tern/utils/general.py", line 9, in<module>
    import regex
  File "/nix/store/w81lgfi35zzy0iwrwwcm5i5acx82nh24-python3.9-regex-2022.3.2/lib/python3.9/site-packages/regex/__init__.py", line 1, in <module>
    from .regex import *
  File "/nix/store/w81lgfi35zzy0iwrwwcm5i5acx82nh24-python3.9-regex-2022.3.2/lib/python3.9/site-packages/regex/regex.py", line 419, in <module>
    import regex._regex_core as _regex_core
  File "/nix/store/w81lgfi35zzy0iwrwwcm5i5acx82nh24-python3.9-regex-2022.3.2/lib/python3.9/site-packages/regex/_regex_core.py", line 21,in <module>
    import regex._regex as _regex
ModuleNotFoundError: No module named 'regex._regex'
```
On `master` it looks fine.
