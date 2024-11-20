From: "mkualquiera" <mkualquiera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: manim-slides
Date: Wed, 20 Nov 2024 00:04:58 +0000
Message-ID: <251914.c2487014826@nixpkgs.nixlore.dev>
In-Reply-To: <251914@nixpkgs.nixlore.dev>
References: <251914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251914#issuecomment-2487014826
X-GitHub-Login: mkualquiera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be broken:
```
  File "/nix/store/j4kd5kqgdpccjlqqbz52cmzvpd99xi6s-python3.12-manim-slides-5.1.9/lib/python3.12/site-packages/manim_slides/present/__init__.py", line 292, in present
    from .player import Player
  File "/nix/store/j4kd5kqgdpccjlqqbz52cmzvpd99xi6s-python3.12-manim-slides-5.1.9/lib/python3.12/site-packages/manim_slides/present/player.py", line 8, in <module>
    from qtpy.QtMultimediaWidgets import QVideoWidget
  File "/nix/store/vm4yqw3hfz503kz8n29dz56zci0pirph-python3.12-qtpy-2.4.1/lib/python3.12/site-packages/qtpy/QtMultimediaWidgets.py", line 15, in <module>
    from PyQt6.QtMultimediaWidgets import *
ModuleNotFoundError: No module named 'PyQt6.QtMultimediaWidgets'
```
Adding ``python3Packages.pyside6`` fixes it, but currently results in a segmentation fault.
