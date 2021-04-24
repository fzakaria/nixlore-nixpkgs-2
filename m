From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timeline: init at 2.4.0
Date: Sat, 24 Apr 2021 09:16:46 +0000
Message-ID: <120453.c826063089@nixpkgs.nixlore.dev>
In-Reply-To: <120453@nixpkgs.nixlore.dev>
References: <120453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120453#issuecomment-826063089
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120453` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- python38Packages.humblewx
- python38Packages.pysvg-py3
- python39Packages.humblewx
- python39Packages.pysvg-py3
- timeline

---

Fails to start:
```
[nix-shell:~/.cache/nixpkgs-review/pr-120453-2]$ timeline
Traceback (most recent call last):
  File "/nix/store/8h7dh80qxvg0bsbp1rxb9k3854ngxdk0-timeline-2.4.0/bin/.timeline-wrapped", line 35, in <module>
    from timelinelib.meta.about import APPLICATION_NAME
  File "/nix/store/8h7dh80qxvg0bsbp1rxb9k3854ngxdk0-timeline-2.4.0/lib/python3.8/site-packages/timelinelib/meta/about.py", line 22, in <module>
    import wx.adv
  File "/nix/store/ii08mxqpcxlywbpirqjk4pnydi9l3b5d-python3.9-wxPython-4.0.7.post2/lib/python3.9/site-packages/wx/__init__.py", line 17, in <module>
    from wx.core import *
  File "/nix/store/ii08mxqpcxlywbpirqjk4pnydi9l3b5d-python3.9-wxPython-4.0.7.post2/lib/python3.9/site-packages/wx/core.py", line 12, in <module>
    from ._core import *
ModuleNotFoundError: No module named 'wx._core'
```
This only happens in this nix-shell, not when installed with `nix-env -f . -iA timeline`. Maybe because nixpkgs-review builds all versions.
