From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.spyder_3: drop
Date: Wed, 23 Jun 2021 04:38:38 +0000
Message-ID: <127846.c866515745@nixpkgs.nixlore.dev>
In-Reply-To: <127846@nixpkgs.nixlore.dev>
References: <127846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127846#issuecomment-866515745
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CQ-editor fails:
```
> ./result/bin/cq-editor -h                                                                                                                                                            
Traceback (most recent call last):
  File "/nix/store/c4n390mriwxgpl4lv4cf9kcm6clypvq0-cq-editor-0.1.1/bin/.cq-editor-wrapped", line 6, in <module>
    from cq_editor.__main__ import main
  File "/nix/store/c4n390mriwxgpl4lv4cf9kcm6clypvq0-cq-editor-0.1.1/lib/python3.7/site-packages/cq_editor/__main__.py", line 12, in <module>
    from .main_window import MainWindow
  File "/nix/store/c4n390mriwxgpl4lv4cf9kcm6clypvq0-cq-editor-0.1.1/lib/python3.7/site-packages/cq_editor/main_window.py", line 7, in <module>
    from .widgets.editor import Editor
  File "/nix/store/c4n390mriwxgpl4lv4cf9kcm6clypvq0-cq-editor-0.1.1/lib/python3.7/site-packages/cq_editor/widgets/editor.py", line 1, in <module>
    from spyder.widgets.sourcecode.codeeditor import  CodeEditor
ModuleNotFoundError: No module named 'spyder.widgets.sourcecode'
```
checkPhase could probably be `cq-editor -h`, it's rudimentary but at least would have picked this one up.

I'll see if I can make a patch that lets us use spyder 4.
