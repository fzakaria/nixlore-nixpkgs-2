From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Thu, 27 Aug 2020 18:21:59 +0000
Message-ID: <96456.c682114052@nixpkgs.nixlore.dev>
In-Reply-To: <96456@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#issuecomment-682114052
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quit ``nix-review`` after running for a few hours. Got a few build failures that aren't on master: ``python3[7,8]Packages.irc``, ``python38Packages.pyls-black``.

Partial logs from ``nix-review``:
```
builder for '/nix/store/ljaqm0qh16iymrdwq1a5xrwipm46vf1m-python3.7-irc-19.0.0.drv' failed with exit code 1; last 10 log lines:
      replace_conflicting=replace_conflicting
    File "/nix/store/mf2yydz1vv5pf1z2gi75akycpcs1vz04-python3.7-setuptools-47.3.1/lib/python3.7/site-packages/pkg_resources/__init__.py", line 1065, in best_match
      return self.obtain(req, installer)
    File "/nix/store/mf2yydz1vv5pf1z2gi75akycpcs1vz04-python3.7-setuptools-47.3.1/lib/python3.7/site-packages/pkg_resources/__init__.py", line 1077, in obtain
      return installer(requirement)
    File "/nix/store/mf2yydz1vv5pf1z2gi75akycpcs1vz04-python3.7-setuptools-47.3.1/lib/python3.7/site-packages/setuptools/dist.py", line 754, in fetch_build_egg
      return fetch_build_egg(self, req)
    File "/nix/store/mf2yydz1vv5pf1z2gi75akycpcs1vz04-python3.7-setuptools-47.3.1/lib/python3.7/site-packages/setuptools/installer.py", line 130, in fetch_build_egg
      raise DistutilsError(str(e))
  distutils.errors.DistutilsError: Command '['/nix/store/bds9nb7jvbc7nmqr9mymar0m5g276cln-python3-3.7.8/bin/python3.7', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmp9ctcdafh', '--quiet', 'toml']' returned non-zero exit status 1.
builder for '/nix/store/qh0w2dgx95hfkvrj5b73yn25ivbgwpyy-python3.8-python-language-server-0.33.1.drv' failed with exit code 1; last 10 log lines:
  FAILED test/plugins/test_definitions.py::test_assignment - AttributeError: 'P...
  FAILED test/plugins/test_highlight.py::test_highlight - AttributeError: 'Posi...
  FAILED test/plugins/test_highlight.py::test_sys_highlight - AttributeError: '...
  FAILED test/plugins/test_hover.py::test_hover - AttributeError: 'PosixPath' o...
  FAILED test/plugins/test_jedi_rename.py::test_jedi_rename - AttributeError: '...
  FAILED test/plugins/test_references.py::test_references - AttributeError: 'Po...
  FAILED test/plugins/test_references.py::test_references_builtin - AttributeEr...
  FAILED test/plugins/test_signature.py::test_signature - AttributeError: 'Posi...
  FAILED test/plugins/test_signature.py::test_multi_line_signature - AttributeE...
  ===== 21 failed, 79 passed, 8 skipped, 6 deselected, 7 warnings in 32.80s ======
cannot build derivation '/nix/store/yghz2lml0461v10bh3in3ia0axwygiak-python3.8-pyls-black-0.4.6.drv': 1 dependencies couldn't be built
builder for '/nix/store/v4zzga2h3a06svbj1jaal7x4rg6clf2z-python3.8-irc-19.0.0.drv' failed with exit code 1; last 10 log lines:
      dist = best[req.key] = env.best_match(
    File "/nix/store/y6pa19m3pz7zfjjxazfmkk4r4z3k572n-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/pkg_resources/__init__.py", line 1065, in best_match
      return self.obtain(req, installer)
    File "/nix/store/y6pa19m3pz7zfjjxazfmkk4r4z3k572n-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/pkg_resources/__init__.py", line 1077, in obtain
      return installer(requirement)
    File "/nix/store/y6pa19m3pz7zfjjxazfmkk4r4z3k572n-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/setuptools/dist.py", line 754, in fetch_build_egg
      return fetch_build_egg(self, req)
    File "/nix/store/y6pa19m3pz7zfjjxazfmkk4r4z3k572n-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/setuptools/installer.py", line 130, in fetch_build_egg
      raise DistutilsError(str(e))
  distutils.errors.DistutilsError: Command '['/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python3.8', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpv5553x7a', '--quiet', 'toml']' returned non-zero exit status 1.
cannot build derivation '/nix/store/dcpsaj6ypa9yrf9dfn2mrx8dprzz8skw-errbot-6.1.1.drv': 1 dependencies couldn't be built
```
