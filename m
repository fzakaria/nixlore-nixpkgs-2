From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2Packages.PyJWT fails to build
Date: Thu, 06 May 2021 04:45:09 +0000
Message-ID: <121883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121883
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`python2Packages.PyJWT` fails to build since it was upgraded to `2.0.1` in [this](https://github.com/NixOS/nixpkgs/blob/78af98a068906cb88fa14c31bd703341562bf890/pkgs/development/python-modules/pyjwt/default.nix#L7) change.

I ran into this issue trying to build nixops, logs in the following section.

**To Reproduce**
Either

`nix-shell -p nixops`

or
```
nix-shell -p python2Packages.pyjwt

these derivations will be built:
  /nix/store/1sil47bdavwacfanpqlpw2dlpprpxb09-python2.7-PyJWT-2.0.1.drv
building '/nix/store/1sil47bdavwacfanpqlpw2dlpprpxb09-python2.7-PyJWT-2.0.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing setuptools-check-hook
unpacking sources
unpacking source archive /nix/store/w1zbzlnx1dwcd2pvg5094550iljjmrai-PyJWT-2.0.1.tar.gz
source root is PyJWT-2.0.1
setting SOURCE_DATE_EPOCH to timestamp 1610906219 of file PyJWT-2.0.1/setup.cfg
patching sources
substituteStream(): WARNING: pattern 'pytest>=4.0.1,<5.0.0' doesn't match anything in file 'setup.py'
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 5, in <module>
    setup()
  File "/nix/store/8yqk17gg1594prmi5hi5ggm9ifr8l4cx-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/__init__.py", line 145, in setup
    return distutils.core.setup(**attrs)
  File "/nix/store/r8xqa85n5m0xg7p6rymwh0ldzf0h5wqv-python-2.7.18/lib/python2.7/distutils/core.py", line 124, in setup
    dist.parse_config_files()
  File "/nix/store/8yqk17gg1594prmi5hi5ggm9ifr8l4cx-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/dist.py", line 702, in parse_config_files
    ignore_option_errors=ignore_option_errors)
  File "/nix/store/8yqk17gg1594prmi5hi5ggm9ifr8l4cx-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/config.py", line 121, in parse_configuration
    meta.parse()
  File "/nix/store/8yqk17gg1594prmi5hi5ggm9ifr8l4cx-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/config.py", line 426, in parse
    section_parser_method(section_options)
  File "/nix/store/8yqk17gg1594prmi5hi5ggm9ifr8l4cx-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/config.py", line 399, in parse_section
    self[name] = value
  File "/nix/store/8yqk17gg1594prmi5hi5ggm9ifr8l4cx-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/config.py", line 184, in __setitem__
    value = parser(value)
  File "/nix/store/8yqk17gg1594prmi5hi5ggm9ifr8l4cx-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/config.py", line 515, in _parse_version
    version = self._parse_attr(value, self.package_dir)
  File "/nix/store/8yqk17gg1594prmi5hi5ggm9ifr8l4cx-python2.7-setuptools-44.0.0/lib/python2.7/site-packages/setuptools/config.py", line 350, in _parse_attr
    value = getattr(module, attr_name)
AttributeError: 'module' object has no attribute '__version__'
builder for '/nix/store/1sil47bdavwacfanpqlpw2dlpprpxb09-python2.7-PyJWT-2.0.1.drv' failed with exit code 1
error: build of '/nix/store/1sil47bdavwacfanpqlpw2dlpprpxb09-python2.7-PyJWT-2.0.1.drv' failed
```
**Additional context**
`python2Packages.PyJWT` is used by a variety of packages including conan (fixed [here](https://github.com/NixOS/nixpkgs/pull/121802/files#diff-845db57ae50183595da2980dbd1f1918698f7ad3845559834c7f61af39686542) via an override).

**Notify maintainers**
@prikhi

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.22, NixOS, 20.09.git.b82a99fd5d9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(andrew): `"nixos-20.09.1599.d105075a1fd"`
 - nixpkgs: `/etc/nixos/nixpkgs`
```
Because multiple packages use python2 and depend on PyJWT, perhaps rather than writing an override for each package depending on it, `python2Packages.PyJWT` should use a different version than in python3?

Slightly related https://github.com/NixOS/nixops/issues/504

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121883
