From: "hansfbaier" <hansfbaier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.fasm: init at 0.0.2.post100
Date: Fri, 08 Sep 2023 06:33:45 +0000
Message-ID: <251333.c1711149788@nixpkgs.nixlore.dev>
In-Reply-To: <251333@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333#issuecomment-1711149788
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff I applied your review notes, and built the packages.
But I noticed something strange: the output derivation only contains the executable binaries,
but no python code for the fasm python library.
For example if I install the python package locally with pip, I also get the following files:
```
~/.local/lib/python3.10/site-packages/fasm $ find .
.
./parser
./parser/antlr_to_tuple.pyx
./parser/fasm.tx
./parser/textx.py
./parser/antlr.py
./parser/__pycache__
./parser/__pycache__/__init__.cpython-310.pyc
./parser/__pycache__/textx.cpython-310.pyc
./parser/__pycache__/antlr.cpython-310.pyc
./parser/__init__.py
./tool.py
./output.py
./version.py
./__pycache__
./__pycache__/tool.cpython-310.pyc
./__pycache__/__init__.cpython-310.pyc
./__pycache__/output.cpython-310.pyc
./__pycache__/version.cpython-310.pyc
./__pycache__/model.cpython-310.pyc
./__init__.py
./model.py
```
Where would those files go in nix?
