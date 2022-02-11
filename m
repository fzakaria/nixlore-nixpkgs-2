From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkcut: crashes when picking up invalid libs from PYTHONPATH
Date: Fri, 11 Feb 2022 08:58:53 +0000
Message-ID: <159179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159179
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`inkcut` currently uses Python 3.9.

However, when running it with Python 3.10 libraries on the PYTHONPATH, it will pick those up and crash. It should probably ignore the PYTHONPATH.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p inkcut python310Packages.atom`
2. `inkcut`

This gives:
```
Logging to /home/aengelen/.config/inkcut/logs/inkcut.txt
2022-02-11 09:52:40,451 | INFO    | inkcut | ========================================
2022-02-11 09:52:40,451 | INFO    | inkcut | Inkcut launched
2022-02-11 09:52:40,451 | INFO    | inkcut | Version: 2.1.3
2022-02-11 09:52:40,452 | INFO    | inkcut | Python: 3.9.9 (main, Nov 15 2021, 18:05:17) 
[GCC 10.3.0]
2022-02-11 09:52:40,452 | INFO    | inkcut | System: uname_result(system='Linux', node='rigter', release='5.16.3', version='#1-NixOS SMP PREEMPT Thu Jan 27 11:03:05 UTC 2022', machine='x86_64')
2022-02-11 09:52:40,452 | INFO    | inkcut | Executable: /nix/store/x24kxyqwqg2ln8kh9ky342kdcmhbng3h-python3-3.9.9/bin/python3.9
2022-02-11 09:52:40,452 | INFO    | inkcut | Args: ['/nix/store/ydxrj57cldsfmma0s86l57dqlmmzcbn2-inkcut-2.1.3/bin/inkcut']
2022-02-11 09:52:40,469 | INFO    | inkcut | Qt: 5.15.3 Api:
2022-02-11 09:52:40,469 | INFO    | inkcut | ========================================
2022-02-11 09:52:40,473 | ERROR   | inkcut | Traceback (most recent call last):
  File "/nix/store/ydxrj57cldsfmma0s86l57dqlmmzcbn2-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/app.py", line 97, in main
    from inkcut.core.workbench import InkcutWorkbench
  File "/nix/store/ydxrj57cldsfmma0s86l57dqlmmzcbn2-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/core/workbench.py", line 20, in <module>
    from atom.api import Str, Instance
  File "/nix/store/ppk8s3dlsbsqnsl76fblwn0b9b55ph6j-python3.10-atom-0.7.0/lib/python3.10/site-packages/atom/api.py", line 11, in <module>
    from .atom import AtomMeta, Atom, observe, set_default
  File "/nix/store/ppk8s3dlsbsqnsl76fblwn0b9b55ph6j-python3.10-atom-0.7.0/lib/python3.10/site-packages/atom/atom.py", line 13, in <module>
    from .catom import (
ModuleNotFoundError: No module named 'atom.catom'

Traceback (most recent call last):
  File "/nix/store/ydxrj57cldsfmma0s86l57dqlmmzcbn2-inkcut-2.1.3/bin/.inkcut-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/ydxrj57cldsfmma0s86l57dqlmmzcbn2-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/app.py", line 97, in main
    from inkcut.core.workbench import InkcutWorkbench
  File "/nix/store/ydxrj57cldsfmma0s86l57dqlmmzcbn2-inkcut-2.1.3/lib/python3.9/site-packages/inkcut/core/workbench.py", line 20, in <module>
    from atom.api import Str, Instance
  File "/nix/store/ppk8s3dlsbsqnsl76fblwn0b9b55ph6j-python3.10-atom-0.7.0/lib/python3.10/site-packages/atom/api.py", line 11, in <module>
    from .atom import AtomMeta, Atom, observe, set_default
  File "/nix/store/ppk8s3dlsbsqnsl76fblwn0b9b55ph6j-python3.10-atom-0.7.0/lib/python3.10/site-packages/atom/atom.py", line 13, in <module>
    from .catom import (
ModuleNotFoundError: No module named 'atom.catom'
```
Note the /nix/store/ppk8s3dlsbsqnsl76fblwn0b9b55ph6j-python3.10-atom-0.7.0 in the stack trace: it's likely picking those up from the `PYTHONPATH` of the shell.

### Expected behavior

Inkcut would start, ignoring the PYTHONPATH

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.3, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`
```
nixpkgs at 98bb5b77c8c6666824a4c13d23befa1e07210ef1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159179
