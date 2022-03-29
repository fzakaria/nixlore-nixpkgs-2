From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: 1.5.3 -> 1.6.1
Date: Tue, 29 Mar 2022 08:26:05 +0000
Message-ID: <166064.c1081579005@nixpkgs.nixlore.dev>
In-Reply-To: <166064@nixpkgs.nixlore.dev>
References: <166064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166064#issuecomment-1081579005
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds, but doesn't seem to play nicely with maestral-gui (maestral-qt) which is stuck at 1.5.3 until we have Qt6 available:
```
Traceback (most recent call last):
  File "/nix/store/f5w9rnr72my31nas8mvms0pqqvjzzx3q-maestral-qt-1.5.3/bin/.maestral_qt-wrapped", line 6, in <module>
    from maestral_qt.__main__ import main
  File "/nix/store/f5w9rnr72my31nas8mvms0pqqvjzzx3q-maestral-qt-1.5.3/lib/python3.9/site-packages/maestral_qt/__main__.py", line 7, in <module>
    from maestral_qt.main import run
  File "/nix/store/f5w9rnr72my31nas8mvms0pqqvjzzx3q-maestral-qt-1.5.3/lib/python3.9/site-packages/maestral_qt/main.py", line 37, in <module>
    from maestral.errors import KeyringAccessError
ModuleNotFoundError: No module named 'maestral.errors'
```
