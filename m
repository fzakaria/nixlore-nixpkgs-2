From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3Packages.frozendict` is failing its tests on darwin
Date: Sat, 20 Nov 2021 14:56:15 +0000
Message-ID: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The tests for `python3Packages.frozendict` are currently failing on darwin and I don't think it's just a test issue and it may not be an upstream issue. Upstream cannot reproduce: https://github.com/Marco-Sulla/python-frozendict/issues/37 (ignore issue title, upstream renamed it)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be on darwin (tested x86_64, macos 10.15)
2. Have a current `nixpkgs`
3. Set `doCheck = false` in `pkgs/development/python-modules/frozendict/default.nix`
4. Running the test suite is overkill to exhibit the issue, simply:
```
$ NIX_PATH="nixpkgs=$(pwd)" nix-shell -p python38Packages.frozendict --pure
[nix-shell:~/nixpkgs]$ python
Python 3.8.12 (default, Nov  6 2021, 01:30:52) 
[Clang 7.1.0 (tags/RELEASE_710/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import frozendict
>>> frozendict.c_ext
True
>>> import pickle
>>> pickle.dumps(frozendict.frozendict({1:2}))
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
_pickle.PicklingError: Can't pickle <class 'dict'>: it's not the same object as builtins.dict
```
### Additional context
A valid way forward could be to simply disable these tests on darwin, because I gather the python-only variant of this package exhibits this same behaviour and so many/most people who just do a naive `pip install frozendict` just get this behaviour anyway. _Alternatively_ we could disable building the c extension entirely on darwin in case some downstream code gets confused by `frozendict.c_ext` being `True` yet pickling not working properly.

### Notify maintainers
@NixOS/darwin-maintainers

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.frozendict
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146765
