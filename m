From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: add lxml dependency
Date: Tue, 16 Aug 2022 08:51:31 +0000
Message-ID: <186868.c1216335707@nixpkgs.nixlore.dev>
In-Reply-To: <186868@nixpkgs.nixlore.dev>
References: <186868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186868#issuecomment-1216335707
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still two binaries fail to run:
```
[nix-shell:~/.cache/nixpkgs-review/pr-186868]$ ./results/mavproxy/bin/mp_tile.py 
Traceback (most recent call last):
  File "/nix/store/zs9s8ncp22dpyvnhn858rpvpsch921g3-MAVProxy-1.8.53/bin/.mp_tile.py-wrapped", line 644, in <module>
    mt = MPTile(debug=opts.debug, service=opts.service,
  File "/nix/store/zs9s8ncp22dpyvnhn858rpvpsch921g3-MAVProxy-1.8.53/bin/.mp_tile.py-wrapped", line 208, in __init__
    raise TileException('unknown tile service %s' % service)
__main__.TileException: unknown tile service OviHybrid
```
```
[nix-shell:~/.cache/nixpkgs-review/pr-186868]$ ./results/mavproxy/bin/MAVExplorer.py 
Traceback (most recent call last):
  File "/nix/store/zs9s8ncp22dpyvnhn858rpvpsch921g3-MAVProxy-1.8.53/bin/.MAVExplorer.py-wrapped", line 32, in <module>
    from lxml import objectify
ImportError: cannot import name 'objectify' from 'lxml' (/nix/store/z4rqrzahlz5ljrf4rrw6hljwf7iqclm1-python3.9-lxml-4.9.1/lib/python3.9/site-packages/lxml/__init__.py)
```Hope it's not too complicated! Thank you for fixing this
