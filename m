From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.myfitnesspal: fix build
Date: Mon, 26 Oct 2020 14:54:30 +0000
Message-ID: <101760.c716600611@nixpkgs.nixlore.dev>
In-Reply-To: <101760@nixpkgs.nixlore.dev>
References: <101760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101760#issuecomment-716600611
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it can't import lxml.etree from the executable.
```
[nix-shell:~/.cache/nixpkgs-review/pr-101760]$ ./results/myfitnesspal/bin/myfitnesspal 
Traceback (most recent call last):
  File "/nix/store/1qqmr57abghbxqw95ig3x4q0q9fgsgm7-python3.8-myfitnesspal-1.16.1/bin/.myfitnesspal-wrapped", line 6, in <module>
    from myfitnesspal.cmdline import main
  File "/nix/store/kib0hpf9pdhdrc7h1pdjarm5gpk8j4q2-python3.7-myfitnesspal-1.16.1/lib/python3.7/site-packages/myfitnesspal/__init__.py", line 1, in <module>
    from myfitnesspal.client import Client  # noqa
  File "/nix/store/kib0hpf9pdhdrc7h1pdjarm5gpk8j4q2-python3.7-myfitnesspal-1.16.1/lib/python3.7/site-packages/myfitnesspal/client.py", line 9, in <module>
    import lxml.html
  File "/nix/store/pz16nz5jzjwmmn1hrngkc46lmwgm0pkp-python3.7-lxml-4.5.2/lib/python3.7/site-packages/lxml/html/__init__.py", line 53, in <module>
    from .. import etree
ImportError: cannot import name 'etree' from 'lxml' (/nix/store/pz16nz5jzjwmmn1hrngkc46lmwgm0pkp-python3.7-lxml-4.5.2/lib/python3.7/site-packages/lxml/__init__.py)
```
