From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 08 Jan 2026 20:46:07 +0000
Message-ID: <216245.c3725720912@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3725720912
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried running again `howdy-gtk` on my end and this gives me a new error (after filling the `pkexec` prompt for administrative rights :
> Error executing /nix/store/p7bs3y8fcii5i9izx45mnddd0hai57a5-howdy-3.0.0/lib/howdy-gtk/init.py: Exec format error

Seems like something is going wrong with the way the wrapper is executed.

EDIT :

I've tried adding the python interpreter shebang but the GUI still doesn't run, I don't think this is the proper way to fix the issue :
```python
Traceback (most recent call last):
  File "/nix/store/6g1zk9kfy8jvsqgb6bszdpfgg7zzhf1l-howdy-3.0.0/lib/howdy-gtk/init.py", line 8, in <module>
    import window
  File "/nix/store/6g1zk9kfy8jvsqgb6bszdpfgg7zzhf1l-howdy-3.0.0/lib/howdy-gtk/window.py", line 13, in <module>
    gi.require_version("Gtk", "3.0")
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/0z5yyjn701gr5fwjdfp2x3jg49qp6vw8-python3-3.13.11-env/lib/python3.13/site-packages/gi/__init__.py", line 132, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Gtk not available
```
Final EDIT: I understand this is probably due to `elevate` not passing the environment variables properly, this breaks the execution, I suppose.
