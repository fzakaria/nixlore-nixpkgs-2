From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] python3Packages.graspy: 0.2.0 -> 0.3.0; unbreak tests
Date: Sun, 20 Sep 2020 10:17:27 +0000
Message-ID: <98308.c695769757@nixpkgs.nixlore.dev>
In-Reply-To: <98308@nixpkgs.nixlore.dev>
References: <98308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98308#issuecomment-695769757
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I get numerous errors on macos 10.14 in `graspy`'s tests:
```
______________________ ERROR collecting tests/test_io.py _______________________
ImportError while importing test module '/private/tmp/nix-build-python3.7-graspy-0.3.drv-0/source/tests/test_io.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
tests/test_io.py:8: in <module>
    import graspy as gs
graspy/__init__.py:9: in <module>
    import graspy.plot
graspy/plot/__init__.py:2: in <module>
    import matplotlib as mpl
/nix/store/xcryb61l6wg6pnfhdh0ywd0cynjlbmhd-python3.7-matplotlib-3.3.1/lib/python3.7/site-packages/matplotlib/__init__.py:174: in <module>
    _check_versions()
/nix/store/xcryb61l6wg6pnfhdh0ywd0cynjlbmhd-python3.7-matplotlib-3.3.1/lib/python3.7/site-packages/matplotlib/__init__.py:159: in _check_versions
    from . import ft2font
E   ImportError: dynamic module does not define module export function (PyInit_ft2font)
```
This is strange because the `master` equivalent builds successfully.
