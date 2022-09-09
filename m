From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniplayer: init at 1.7.0
Date: Fri, 09 Sep 2022 08:51:30 +0000
Message-ID: <190380.c1241692956@nixpkgs.nixlore.dev>
In-Reply-To: <190380@nixpkgs.nixlore.dev>
References: <190380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190380#issuecomment-1241692956
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to start for me
```
[nix-shell:~/.cache/nixpkgs-review/pr-190380]$ ./results/python310Packages.miniplayer/bin/miniplayer 
Traceback (most recent call last):
  File "/nix/store/sfdwbf9zhk37fa4q8kdav0fw6ngyxmak-python3.10-miniplayer-1.7.0/bin/.miniplayer-wrapped", line 6, in <module>
    import pixcat
  File "/nix/store/3bjfnvqazj107j0ddm4dnrjhjnx1jyfw-python3.9-pixcat-0.1.4/lib/python3.9/site-packages/pixcat/__init__.py", line 6, in <module>
    from .image import Image
  File "/nix/store/3bjfnvqazj107j0ddm4dnrjhjnx1jyfw-python3.9-pixcat-0.1.4/lib/python3.9/site-packages/pixcat/image.py", line 13, in <module>
    from PIL import Image as PILImage
  File "/nix/store/2316gkw2s7c71z7s4y6swb7vfj5ivgg9-python3.9-pillow-9.2.0/lib/python3.9/site-packages/PIL/Image.py", line 100, in <module>
    from . import _imaging as core
ImportError: cannot import name '_imaging' from 'PIL' (/nix/store/2316gkw2s7c71z7s4y6swb7vfj5ivgg9-python3.9-pillow-9.2.0/lib/python3.9/site-packages/PIL/__init__.py)
```
Since this is a Python application and not a module, shouldn't this be just called `miniplayer` instead of `python3Packages.miniplayer`?
