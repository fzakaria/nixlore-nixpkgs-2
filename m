From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyqt4: 4.12 -> 4.12.3
Date: Tue, 31 Aug 2021 22:21:35 +0000
Message-ID: <123263.c909688785@nixpkgs.nixlore.dev>
In-Reply-To: <123263@nixpkgs.nixlore.dev>
References: <123263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123263#issuecomment-909688785
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks `python2Packages.pyqt4` for me.
```
$ nix shell --impure --expr "with import (builtins.getFlake \"github:NixOS/nixpkgs/fe93438d3aee77e20ef4560abadcd5e2cdd9ff82\") {}; python2.withPackages (ps: [ ps.pyqt4 ])" -c python2
Python 2.7.18 (default, Apr 19 2020, 21:45:35) 
[GCC 10.2.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import PyQt4.QtCore
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ImportError: No module named sip
>>> 
$ nix shell --impure --expr "with import (builtins.getFlake \"github:NixOS/nixpkgs/f515d1f93c403dae2947924ceda8556afc4ad788\") {}; python2.withPackages (ps: [ ps.pyqt4 ])" -c python2
Python 2.7.18 (default, Apr 19 2020, 21:45:35) 
[GCC 10.2.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import PyQt4.QtCore
>>> 
```
