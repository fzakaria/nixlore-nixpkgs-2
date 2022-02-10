From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.enaml: 0.14.0 -> 0.14.1
Date: Thu, 10 Feb 2022 15:11:25 +0000
Message-ID: <158977.c1035034896@nixpkgs.nixlore.dev>
In-Reply-To: <158977@nixpkgs.nixlore.dev>
References: <158977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158977#issuecomment-1035034896
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused: inkcut seems to work both on master (a64e0c0ea3d), this PR (a64e0c0) and when I manually merge those together, but not inside the `nixpkgs-review pr 158977` environment: there I get:
```
2022-02-10 16:10:24,262 | INFO    | inkcut | ========================================
2022-02-10 16:10:24,262 | INFO    | inkcut | Inkcut launched
2022-02-10 16:10:24,262 | INFO    | inkcut | Version: 2.1.3
2022-02-10 16:10:24,262 | INFO    | inkcut | Python: 3.9.9 (main, Nov 15 2021, 18:05:17) 
[GCC 10.3.0]
2022-02-10 16:10:24,262 | INFO    | inkcut | System: uname_result(system='Linux', node='rigter', release='5.16.3', version='#1-NixOS SMP PREEMPT Thu Jan 27 11:03:05 UTC 2022', machine='x86_64')
2022-02-10 16:10:24,262 | INFO    | inkcut | Executable: /nix/store/x24kxyqwqg2ln8kh9ky342kdcmhbng3h-python3-3.9.9/bin/python3.9
2022-02-10 16:10:24,262 | INFO    | inkcut | Args: ['/nix/store/x2pcarhl5n1bsk77162n1sbb0hg3lz6c-inkcut-2.1.3/bin/inkcut']
2022-02-10 16:10:24,283 | INFO    | inkcut | Qt: 5.15.3 Api:
2022-02-10 16:10:24,284 | INFO    | inkcut | ========================================
2022-02-10 16:10:24,290 | ERROR   | inkcut | Traceback (most recent call last):
  File "/nix/store/x2pcarhl5n1bsk77162n1sbb0hg3lz6c-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/app.py", line 97, in main
    from inkcut.core.workbench import InkcutWorkbench
  File "/nix/store/x2pcarhl5n1bsk77162n1sbb0hg3lz6c-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/core/workbench.py", line 20, in <module>
    from atom.api import Str, Instance
  File "/nix/store/ppk8s3dlsbsqnsl76fblwn0b9b55ph6j-python3.10-atom-0.7.0/lib/python3.10/site-packages/atom/api.py", line 11, in <module>
    from .atom import AtomMeta, Atom, observe, set_default
  File "/nix/store/ppk8s3dlsbsqnsl76fblwn0b9b55ph6j-python3.10-atom-0.7.0/lib/python3.10/site-packages/atom/atom.py", line 13, in <module>
    from .catom import (
ModuleNotFoundError: No module named 'atom.catom'

Traceback (most recent call last):
  File "/nix/store/x2pcarhl5n1bsk77162n1sbb0hg3lz6c-inkcut-2.1.3/bin/.inkcut-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/x2pcarhl5n1bsk77162n1sbb0hg3lz6c-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/app.py", line 97, in main
    from inkcut.core.workbench import InkcutWorkbench
  File "/nix/store/x2pcarhl5n1bsk77162n1sbb0hg3lz6c-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/core/workbench.py", line 20, in <module>
    from atom.api import Str, Instance
  File "/nix/store/ppk8s3dlsbsqnsl76fblwn0b9b55ph6j-python3.10-atom-0.7.0/lib/python3.10/site-packages/atom/api.py", line 11, in <module>
    from .atom import AtomMeta, Atom, observe, set_default
  File "/nix/store/ppk8s3dlsbsqnsl76fblwn0b9b55ph6j-python3.10-atom-0.7.0/lib/python3.10/site-packages/atom/atom.py", line 13, in <module>
    from .catom import (
ModuleNotFoundError: No module named 'atom.catom'
```
I'll look closer when I have more time.
