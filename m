From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeline: fix build, migrate to wxPython_4_2
Date: Sun, 19 Mar 2023 19:30:05 +0000
Message-ID: <221908.c1475374419@nixpkgs.nixlore.dev>
In-Reply-To: <221908@nixpkgs.nixlore.dev>
References: <221908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221908#issuecomment-1475374419
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I guess there are a lot of Python errors under nixpkgs-review that are not reproducible outside

I remember there are some issues.

I get the same issue when using nix-build inside nixpkgs-review, but when i run it on master, i get the same result, but it works!
```
[nix-shell:~/.cache/nixpkgs-review/pr-221908]$ nix-build nixpkgs/ -A timeline
/nix/store/8i3j6z42xqlkbdhig91b83sz4xjkiz96-timeline-2.6.0

[nix-shell:~/.cache/nixpkgs-review/pr-221908]$ /nix/store/8i3j6z42xqlkbdhig91b83sz4xjkiz96-timeline-2.6.0/bin/timeline 
Traceback (most recent call last):
  File "/nix/store/8i3j6z42xqlkbdhig91b83sz4xjkiz96-timeline-2.6.0/bin/.timeline-wrapped", line 35, in <module>
    from timelinelib.meta.about import APPLICATION_NAME
  File "/nix/store/8i3j6z42xqlkbdhig91b83sz4xjkiz96-timeline-2.6.0/lib/python3.10/site-packages/timelinelib/meta/about.py", line 22, in <module>
    import wx.adv
  File "/nix/store/ybmj998j1vbnqw856y3nv7ssdb9mnn9m-python3.11-wxPython-4.2.0/lib/python3.11/site-packages/wx/__init__.py", line 17, in <module>
    from wx.core import *
  File "/nix/store/ybmj998j1vbnqw856y3nv7ssdb9mnn9m-python3.11-wxPython-4.2.0/lib/python3.11/site-packages/wx/core.py", line 12, in <module>
    from ._core import *
ModuleNotFoundError: No module named 'wx._core'
```
```
[davidak@gaming:~/code/nixpkgs]$ nix-build . -A timeline
/nix/store/8i3j6z42xqlkbdhig91b83sz4xjkiz96-timeline-2.6.0

[davidak@gaming:~/code/nixpkgs]$ /nix/store/8i3j6z42xqlkbdhig91b83sz4xjkiz96-timeline-2.6.0/bin/timeline 

[davidak@gaming:~/code/nixpkgs]$ echo $?
0
```
So everything is OK here.
