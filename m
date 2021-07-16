From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivy: 1.3.1 -> 1.4.0
Date: Fri, 16 Jul 2021 20:47:49 +0000
Message-ID: <130295.c881709424@nixpkgs.nixlore.dev>
In-Reply-To: <130295@nixpkgs.nixlore.dev>
References: <130295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130295#issuecomment-881709424
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[milan@nixos-t14s:~]$ nix-shell -p archivy

[nix-shell:~]$ archivy init
Traceback (most recent call last):
  File "/nix/store/h12d4jkr5igry869a1pn0awck2wxcji3-archivy-1.4.0/bin/.archivy-wrapped", line 6, in <module>
    from archivy.cli import cli
  File "/nix/store/h12d4jkr5igry869a1pn0awck2wxcji3-archivy-1.4.0/lib/python3.8/site-packages/archivy/__init__.py", line 11, in <module>
    from archivy.api import api_bp
  File "/nix/store/h12d4jkr5igry869a1pn0awck2wxcji3-archivy-1.4.0/lib/python3.8/site-packages/archivy/api.py", line 8, in <module>
    from archivy.models import DataObj, User
  File "/nix/store/h12d4jkr5igry869a1pn0awck2wxcji3-archivy-1.4.0/lib/python3.8/site-packages/archivy/models.py", line 2, in <module>
    from pkg_resources import require
ModuleNotFoundError: No module named 'pkg_resources'
```
Could be fixed with
```
     archivy.overridePythonAttrs (attrs: {
        propagatedBuildInputs = (attrs.propagatedBuildInputs ++ [ python3Packages.setuptools ]);
      })
```
missing setuptools?
