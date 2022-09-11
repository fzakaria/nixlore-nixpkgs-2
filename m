From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PySolFC: does not start: "ModuleNotFoundError: No module named 'time.clock'; 'time' is not a package"
Date: Sun, 11 Sep 2022 15:43:14 +0000
Message-ID: <190799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190799
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package PySolFC is broken: It does not even start but throws an exception.
Looks like noone has ever tested this. :(

### Steps To Reproduce
1. nix-shell -p pysolfc
2. pysol.py
Traceback (most recent call last):
  File "/nix/store/y3xs17qmzs898jyjcbp9vbcj2kkjqhgz-PySolFC-2.6.4/bin/.pysol.py-wrapped", line 37, in <module>
    from pysollib.main import main  # noqa: E402,I202
  File "/nix/store/y3xs17qmzs898jyjcbp9vbcj2kkjqhgz-PySolFC-2.6.4/lib/python3.9/site-packages/pysollib/main.py", line 30, in <module>
    from pysollib.app import Application
  File "/nix/store/y3xs17qmzs898jyjcbp9vbcj2kkjqhgz-PySolFC-2.6.4/lib/python3.9/site-packages/pysollib/app.py", line 31, in <module>
    from pysollib.gamedb import GAME_DB, GI, loadGame
  File "/nix/store/y3xs17qmzs898jyjcbp9vbcj2kkjqhgz-PySolFC-2.6.4/lib/python3.9/site-packages/pysollib/gamedb.py", line 28, in <module>
    from pysollib.mfxutil import Struct, print_err
  File "/nix/store/y3xs17qmzs898jyjcbp9vbcj2kkjqhgz-PySolFC-2.6.4/lib/python3.9/site-packages/pysollib/mfxutil.py", line 146, in <module>
    uclock = time.clock
AttributeError: module 'time' has no attribute 'clock'

### Notify maintainers
@kierdavis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190799
