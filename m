From: "rasmus-kirk" <rasmus-kirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mnamer package broken
Date: Thu, 09 Sep 2021 14:49:13 +0000
Message-ID: <137188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137188
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing `mnamer` package is broken and will not build

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install mnamer (`nix-shell -p mnamer`)
2. Get error

### Error log
```console
user@nixos:~/ > nix-shell -p mnamer
this derivation will be built:
  /nix/store/s2854qvcjaqagql4q5fhfn8cps9d3sz9-mnamer-2.5.3.drv
building '/nix/store/s2854qvcjaqagql4q5fhfn8cps9d3sz9-mnamer-2.5.3.drv'...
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
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/8cpdddcxm1hpvx9z7d2i3p0xjc7v1pq1-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/network/test_providers__tvmaze.py
patching sources
applying patch /nix/store/fr32li110zsp2l6r7h2vj5kqnqvibmis-remove_requirements.patch
patching file setup.py
applying patch /nix/store/4g72hj8sjdy5j70n0xkznnax0x429l2l-update_hack.patch
patching file mnamer/utils.py
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/mnamer
copying mnamer/endpoints.py -> build/lib/mnamer
copying mnamer/__init__.py -> build/lib/mnamer
copying mnamer/__version__.py -> build/lib/mnamer
copying mnamer/__main__.py -> build/lib/mnamer
copying mnamer/argument.py -> build/lib/mnamer
copying mnamer/const.py -> build/lib/mnamer
copying mnamer/utils.py -> build/lib/mnamer
copying mnamer/tty.py -> build/lib/mnamer
copying mnamer/providers.py -> build/lib/mnamer
copying mnamer/setting_spec.py -> build/lib/mnamer
copying mnamer/setting_store.py -> build/lib/mnamer
copying mnamer/metadata.py -> build/lib/mnamer
copying mnamer/exceptions.py -> build/lib/mnamer
copying mnamer/types.py -> build/lib/mnamer
copying mnamer/frontends.py -> build/lib/mnamer
copying mnamer/language.py -> build/lib/mnamer
copying mnamer/target.py -> build/lib/mnamer
running egg_info
creating mnamer.egg-info
writing mnamer.egg-info/PKG-INFO
writing dependency_links to mnamer.egg-info/dependency_links.txt
writing entry points to mnamer.egg-info/entry_points.txt
writing top-level names to mnamer.egg-info/top_level.txt
writing manifest file 'mnamer.egg-info/SOURCES.txt'
reading manifest file 'mnamer.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'mnamer.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/endpoints.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/__init__.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/__version__.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/__main__.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/argument.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/const.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/utils.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/tty.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/providers.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/setting_spec.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/setting_store.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/metadata.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/exceptions.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/types.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/frontends.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/language.py -> build/bdist.linux-x86_64/wheel/mnamer
copying build/lib/mnamer/target.py -> build/bdist.linux-x86_64/wheel/mnamer
running install_egg_info
Copying mnamer.egg-info to build/bdist.linux-x86_64/wheel/mnamer-2.5.3-py3.9.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/mnamer-2.5.3.dist-info/WHEEL
creating 'dist/mnamer-2.5.3-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'mnamer/__init__.py'
adding 'mnamer/__main__.py'
adding 'mnamer/__version__.py'
adding 'mnamer/argument.py'
adding 'mnamer/const.py'
adding 'mnamer/endpoints.py'
adding 'mnamer/exceptions.py'
adding 'mnamer/frontends.py'
adding 'mnamer/language.py'
adding 'mnamer/metadata.py'
adding 'mnamer/providers.py'
adding 'mnamer/setting_spec.py'
adding 'mnamer/setting_store.py'
adding 'mnamer/target.py'
adding 'mnamer/tty.py'
adding 'mnamer/types.py'
adding 'mnamer/utils.py'
adding 'mnamer-2.5.3.dist-info/METADATA'
adding 'mnamer-2.5.3.dist-info/WHEEL'
adding 'mnamer-2.5.3.dist-info/entry_points.txt'
adding 'mnamer-2.5.3.dist-info/top_level.txt'
adding 'mnamer-2.5.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./mnamer-2.5.3-py2.py3-none-any.whl
Installing collected packages: mnamer
Successfully installed mnamer-2.5.3
/build/source
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pnidpgnfmgaikamsd4c1zvxynax603j3-mnamer-2.5.3
strip is /nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pnidpgnfmgaikamsd4c1zvxynax603j3-mnamer-2.5.3/lib  /nix/store/pnidpgnfmgaikamsd4c1zvxynax603j3-mnamer-2.5.3/bin 
patching script interpreter paths in /nix/store/pnidpgnfmgaikamsd4c1zvxynax603j3-mnamer-2.5.3
checking for references to /build/ in /nix/store/pnidpgnfmgaikamsd4c1zvxynax603j3-mnamer-2.5.3...
Rewriting #!/nix/store/1g54cwl6m78rgrqsnn1pp29dbvldpvsd-python3-3.9.6/bin/python3.9 to #!/nix/store/1g54cwl6m78rgrqsnn1pp29dbvldpvsd-python3-3.9.6
wrapping `/nix/store/pnidpgnfmgaikamsd4c1zvxynax603j3-mnamer-2.5.3/bin/mnamer'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
no Makefile or custom installCheckPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
pytestCheckPhase
Executing pytestCheckPhase
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/__init__.py:4: in <module>
    from mnamer.const import SUBTITLE_CONTAINERS
mnamer/const.py:9: in <module>
    from babelfish import __version__ as babelfish_version
E   ImportError: cannot import name '__version__' from 'babelfish' (/nix/store/3jd3k2hkp2bpwad2jhlm2fm1i34hmb1q-python3.9-babelfish-0.6.0/lib/python3.9/site-packages/babelfish/__init__.py)
error: builder for '/nix/store/s2854qvcjaqagql4q5fhfn8cps9d3sz9-mnamer-2.5.3.drv' failed with exit code 4;
       last 10 log lines:
       > pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > pytestCheckPhase
       > Executing pytestCheckPhase
       > ImportError while loading conftest '/build/source/tests/conftest.py'.
       > tests/__init__.py:4: in <module>
       >     from mnamer.const import SUBTITLE_CONTAINERS
       > mnamer/const.py:9: in <module>
       >     from babelfish import __version__ as babelfish_version
       > E   ImportError: cannot import name '__version__' from 'babelfish' (/nix/store/3jd3k2hkp2bpwad2jhlm2fm1i34hmb1q-python3.9-babelfish-0.6.0/lib/python3.9/site-packages/babelfish/__init__.py)
       For full logs, run 'nix log /nix/store/s2854qvcjaqagql4q5fhfn8cps9d3sz9-mnamer-2.5.3.drv'.
user@nixos:~/ > nix log /nix/store/s2854qvcjaqagql4q5fhfn8cps9d3sz9-mnamer-2.5.3.drv
```
### Notify maintainers

@urlordjames

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
user@nixos:~/ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.11pre313466.bc06c93905f, nixpkgs-21.11pre313466.bc06c93905f, anbox-2021-06-refresh.tar.gz-2021-06-refresh"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137188
