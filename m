From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.12.1 -> 5.15.0
Date: Thu, 20 Oct 2022 17:22:52 +0000
Message-ID: <196410.c1285901801@nixpkgs.nixlore.dev>
In-Reply-To: <196410@nixpkgs.nixlore.dev>
References: <196410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196410#issuecomment-1285901801
X-GitHub-Login: tmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, now I get
```
Traceback (most recent call last):
  File "/nix/store/22p02rr6mpfs30dm215am0cgw62d06cm-ulauncher-5.15.0/bin/.ulauncher-wrapped", line 28, in <module>
    from ulauncher.main import main
  File "/nix/store/22p02rr6mpfs30dm215am0cgw62d06cm-ulauncher-5.15.0/lib/python3.10/site-packages/ulauncher/main.py", line 25, in <module>
    from ulauncher.ui.windows.UlauncherWindow import UlauncherWindow
  File "/nix/store/22p02rr6mpfs30dm215am0cgw62d06cm-ulauncher-5.15.0/lib/python3.10/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 11, in <module>
    gi.require_version('Keybinder', '3.0')
  File "/nix/store/0r0x4g07zd3nrrrlla8hfzsg88sfp0as-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Keybinder not available
```
It worked for me with only `gobject-introspection` moved to `nativeBuildInputs`. Did it not for you?
