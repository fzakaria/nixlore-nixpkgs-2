From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyotp: Disable on Python27
Date: Thu, 08 Oct 2020 21:30:30 +0000
Message-ID: <100023.c705834398@nixpkgs.nixlore.dev>
In-Reply-To: <100023@nixpkgs.nixlore.dev>
References: <100023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100023#issuecomment-705834398
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you add a pythonImportsCheck then please?

Quite new to python packaging, was not aware of this being a thing. Thanks. This showed me the application does not work at all with python 2.7, so I've adjusted the PR accordingly. I've still added an `pythonImportsCheck`, as it can't hurt to check.
```
Check whether the following modules can be imported: pyotp
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/5r503z502ign3045p957svdajs574fny-python-2.7.18/lib/python2.7/importlib/__init__.py", line 37, in import_module
    __import__(name)
  File "/nix/store/6mj608cz3749m4vz0b36bzvmbnddhma1-python2.7-pyotp-2.4.0/lib/python2.7/site-packages/pyotp/__init__.py", line 14
    length: int = 16,
          ^
SyntaxError: invalid syntax
builder for '/nix/store/f0nd7gwg3ymrlmd4hfcdpb2x94cgki5a-python2.7-pyotp-2.4.0.drv' failed with exit code 1
error: build of '/nix/store/f0nd7gwg3ymrlmd4hfcdpb2x94cgki5a-python2.7-pyotp-2.4.0.drv' failed
```
