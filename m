From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python develop mode broken
Date: Tue, 26 Jan 2021 15:19:52 +0000
Message-ID: <110862.c767614456@nixpkgs.nixlore.dev>
In-Reply-To: <110862@nixpkgs.nixlore.dev>
References: <110862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110862#issuecomment-767614456
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with a slightly different setup where I have a Python package instead of a Python module.

```
$ tree
.
├── foobar
│   ├── __init__.py
├── setup.py
└── shell.nix

4 directories, 9 files

$ cat foobar/__init__.py

$ cat setup.py
if __name__ == "__main__":

    from setuptools import setup, find_packages

    setup(
        packages = find_packages(),
        name = "foobar",
        version = "0.0.0",
        author = "John Doe",
        description = "Minimal Python project",
    )
```

I have the same issue with this setup too.
