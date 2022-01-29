From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus-python not loading python-extension
Date: Sat, 29 Jan 2022 17:09:34 +0000
Message-ID: <126074.c1024949468@nixpkgs.nixlore.dev>
In-Reply-To: <126074@nixpkgs.nixlore.dev>
References: <126074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126074#issuecomment-1024949468
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nautilus in the console shows the following with `mat2` installed:
```python-traceback
Traceback (most recent call last):
  File "/home/jtojnar/.nix-profile/share/nautilus-python/extensions/mat2.py", line 28, in <module>
    from libmat2 import parser_factory
  File "/nix/store/x7rfd5lxym1zx7m15yhk0i6hlbfr4cwd-python3.9-mat2-0.12.3/lib/python3.9/site-packages/libmat2/parser_factory.py", line 30, in <module>
    __load_all_parsers()
  File "/nix/store/x7rfd5lxym1zx7m15yhk0i6hlbfr4cwd-python3.9-mat2-0.12.3/lib/python3.9/site-packages/libmat2/parser_factory.py", line 27, in __load_all_parsers
    importlib.import_module('.' + name, package='libmat2')
  File "/nix/store/gras7a25yy9f7djmzrgh1bsiiacg0s9c-python3-3.9.9/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/x7rfd5lxym1zx7m15yhk0i6hlbfr4cwd-python3.9-mat2-0.12.3/lib/python3.9/site-packages/libmat2/images.py", line 6, in <module>
    import cairo
ModuleNotFoundError: No module named 'cairo'
```
so that is an issue with extra dependencies (`python3.pkgs.pycairo`). I guess the best solution would be manipulating python path in mat2 like python wrappers do.
