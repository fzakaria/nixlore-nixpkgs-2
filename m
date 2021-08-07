From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eddy: 1.2.1 -> 3.0
Date: Sat, 07 Aug 2021 19:58:20 +0000
Message-ID: <117175.c894700623@nixpkgs.nixlore.dev>
In-Reply-To: <117175@nixpkgs.nixlore.dev>
References: <117175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117175#issuecomment-894700623
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> v3.0 produces an error at runtime
>
> ```
> Traceback (most recent call last):
>   File "/nix/store/0s8iqgsh7iqnl1qfvp0gqf7bbp2lrc1g-eddy-3.0/bin/..eddy-wrapped-wrapped", line 6, in <module>
>     from eddy.core.application import main
>   File "/nix/store/0s8iqgsh7iqnl1qfvp0gqf7bbp2lrc1g-eddy-3.0/lib/python3.8/site-packages/eddy/core/application.py", line 83, in <module>
>     from eddy.core.project import (
>   File "/nix/store/0s8iqgsh7iqnl1qfvp0gqf7bbp2lrc1g-eddy-3.0/lib/python3.8/site-packages/eddy/core/project.py", line 48, in <module>
>     from eddy.core.items.nodes.attribute_iri import AttributeNode
>   File "/nix/store/0s8iqgsh7iqnl1qfvp0gqf7bbp2lrc1g-eddy-3.0/lib/python3.8/site-packages/eddy/core/items/nodes/attribute_iri.py", line 10, in <module>
>     from eddy.core.items.nodes.common.base import AbstractNode, OntologyEntityNode
>   File "/nix/store/0s8iqgsh7iqnl1qfvp0gqf7bbp2lrc1g-eddy-3.0/lib/python3.8/site-packages/eddy/core/items/nodes/common/base.py", line 48, in <module>
>     from eddy.core.owl import IRIRender
>   File "/nix/store/0s8iqgsh7iqnl1qfvp0gqf7bbp2lrc1g-eddy-3.0/lib/python3.8/site-packages/eddy/core/owl.py", line 37, in <module>
>     from PyQt5 import QtXmlPatterns
> ImportError: cannot import name 'QtXmlPatterns' from 'PyQt5' (/nix/store/qr1clxdvmnm420nl8bh252fbax78wicr-python3.8-PyQt5-5.15.2/lib/python3.8/site-packages/PyQt5/__init__.py)
> ```
pyqt5 has to be compiled with `qtxmlpatterns.dev`
https://archlinux.org/packages/extra/x86_64/qt5-xmlpatterns/files/
https://github.com/archlinux/svntogit-packages/blob/packages/pyqt5/trunk/PKGBUILD
