From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch, opensnitch-ui: 1.3.6 > 1.4.3
Date: Thu, 09 Dec 2021 19:33:45 +0000
Message-ID: <148612.c990168176@nixpkgs.nixlore.dev>
In-Reply-To: <148612@nixpkgs.nixlore.dev>
References: <148612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148612#issuecomment-990168176
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow running `opensnitch-ui` fails because it can't find `ui_pb2.py` in opensnitch python package.
```
$ opensnitch-ui
Traceback (most recent call last):
  File "/nix/store/qbqbsb1zbzbcrf421pdrby3qa7qj4rq5-opensnitch-ui-1.4.2/bin/.opensnitch-ui-wrapped", line 23, in <module>
    from opensnitch.service import UIService
  File "/nix/store/qbqbsb1zbzbcrf421pdrby3qa7qj4rq5-opensnitch-ui-1.4.2/lib/python3.9/site-packages/opensnitch/service.py", line 13, in <module>
    from opensnitch import ui_pb2
ImportError: cannot import name 'ui_pb2' from 'opensnitch' (/nix/store/qbqbsb1zbzbcrf421pdrby3qa7qj4rq5-opensnitch-ui-1.4.2/lib/python3.9/site-packages/opensnitch/__init__.py)
```
The file `ui_pb2` is missing but don't know why:
```
ls /nix/store/qbqbsb1zbzbcrf421pdrby3qa7qj4rq5-opensnitch-ui-1.4.2/lib/python3.9/site-packages/opensnitch
config.py  customwidgets.py  database.py  desktop_parser.py  dialogs  __init__.py  nodes.py  __pycache__  res  service.py  utils.py  version.py
```
