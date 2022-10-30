From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mypyc command (in mypy package) setuptools error
Date: Sun, 30 Oct 2022 18:28:43 +0000
Message-ID: <198614.c1296321570@nixpkgs.nixlore.dev>
In-Reply-To: <198614@nixpkgs.nixlore.dev>
References: <198614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198614#issuecomment-1296321570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mypyc creates a build directory with a setup.py file that contains the following

```python
from setuptools import setup
from mypyc.build import mypycify

setup(name='mypyc_output',
      ext_modules=mypycify([], opt_level="3", debug_level="1"),
)
```

For that to work we would need to leak setuptools into the user environment. Also I think mypyc is a build tool that you shouldn't normally execute like you did which means this is not a bug. You likely want to execute mypy or dmpypy.
