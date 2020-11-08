From: "ldeck" <ldeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yq 2.11.1 fails to install
Date: Sun, 08 Nov 2020 17:03:03 +0000
Message-ID: <103154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103154
X-GitHub-Login: ldeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
yq fails to install with the latest nixpkgs and/or version.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-channel --update; nix-env -iA nixpkgs.nix
2. nix-env -i yq

**Expected behavior**
Installs without error.

**Additional context**
I had previously happily installed yq with an older nixpkgs-unstable. Upgrading myPackages failed with yq included. So I excluded it to proceed. Attempting to re-install it individually fails with an illegal arg.
```
% nix-env -i yq
installing 'yq-2.11.1'
these derivations will be built:
  /nix/store/4xy8aqbbd14zf1jw6zvav0kkijzx26s6-python3.8-yq-2.11.1.drv
building '/nix/store/4xy8aqbbd14zf1jw6zvav0kkijzx26s6-python3.8-yq-2.11.1.drv'...
Sourcing python-recompile-bytecode-hook.sh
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
unpacking sources
unpacking source archive /nix/store/wnabq2cy7c7j6yb0jxswl4qjzdbiphp2-yq-2.11.1.tar.gz
source root is yq-2.11.1
setting SOURCE_DATE_EPOCH to timestamp 1601159750 of file yq-2.11.1/yq.egg-info/top_level.txt
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/yq
copying yq/version.py -> build/lib/yq
copying yq/compat.py -> build/lib/yq
copying yq/__init__.py -> build/lib/yq
copying yq/dumper.py -> build/lib/yq
copying yq/parser.py -> build/lib/yq
copying yq/loader.py -> build/lib/yq
copying yq/__main__.py -> build/lib/yq
running egg_info
writing yq.egg-info/PKG-INFO
writing dependency_links to yq.egg-info/dependency_links.txt
writing entry points to yq.egg-info/entry_points.txt
writing requirements to yq.egg-info/requires.txt
writing top-level names to yq.egg-info/top_level.txt
reading manifest file 'yq.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'yq.egg-info/SOURCES.txt'
installing to build/bdist.macosx-10.6-x86_64/wheel
running install
running install_lib
creating build/bdist.macosx-10.6-x86_64
creating build/bdist.macosx-10.6-x86_64/wheel
creating build/bdist.macosx-10.6-x86_64/wheel/yq
copying build/lib/yq/version.py -> build/bdist.macosx-10.6-x86_64/wheel/yq
copying build/lib/yq/compat.py -> build/bdist.macosx-10.6-x86_64/wheel/yq
copying build/lib/yq/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/yq
copying build/lib/yq/dumper.py -> build/bdist.macosx-10.6-x86_64/wheel/yq
copying build/lib/yq/parser.py -> build/bdist.macosx-10.6-x86_64/wheel/yq
copying build/lib/yq/loader.py -> build/bdist.macosx-10.6-x86_64/wheel/yq
copying build/lib/yq/__main__.py -> build/bdist.macosx-10.6-x86_64/wheel/yq
running install_egg_info
Copying yq.egg-info to build/bdist.macosx-10.6-x86_64/wheel/yq-2.11.1-py3.8.egg-info
running install_scripts
creating build/bdist.macosx-10.6-x86_64/wheel/yq-2.11.1.dist-info/WHEEL
creating 'dist/yq-2.11.1-py2.py3-none-any.whl' and adding 'build/bdist.macosx-10.6-x86_64/wheel' to it
adding 'yq/__init__.py'
adding 'yq/__main__.py'
adding 'yq/compat.py'
adding 'yq/dumper.py'
adding 'yq/loader.py'
adding 'yq/parser.py'
adding 'yq/version.py'
adding 'yq-2.11.1.dist-info/LICENSE'
adding 'yq-2.11.1.dist-info/METADATA'
adding 'yq-2.11.1.dist-info/WHEEL'
adding 'yq-2.11.1.dist-info/entry_points.txt'
adding 'yq-2.11.1.dist-info/top_level.txt'
adding 'yq-2.11.1.dist-info/RECORD'
removing build/bdist.macosx-10.6-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.8-yq-2.11.1.drv-0/yq-2.11.1/dist /private/tmp/nix-build-python3.8-yq-2.11.1.drv-0/yq-2.11.1
Processing ./yq-2.11.1-py2.py3-none-any.whl
Requirement already satisfied: setuptools in /nix/store/0sm4pqw3l3zc69y70bp04kjf212mmgga-python3.8-setuptools-47.3.1/lib/python3.8/site-packages (from yq==2.11.1) (47.3.1.post20201007)
Requirement already satisfied: argcomplete>=1.8.1 in /nix/store/63hxxkklws5mw2qbm4y5l1m13r0vyx2a-python3.8-argcomplete-1.12.1/lib/python3.8/site-packages (from yq==2.11.1) (1.12.1)
Requirement already satisfied: PyYAML>=3.11 in /nix/store/256sqjn9yf2rk4nmhxg2hfj70cvr791k-python3.8-PyYAML-5.3.1/lib/python3.8/site-packages (from yq==2.11.1) (5.3.1)
Requirement already satisfied: xmltodict>=0.11.0 in /nix/store/z0gbb3xf2i3s0r2jhh0g4wpkgfvn1wwl-python3.8-xmltodict-0.12.0/lib/python3.8/site-packages (from yq==2.11.1) (0.12.0)
Installing collected packages: yq
  WARNING: The scripts xq and yq are installed in '/nix/store/r39mp8gmssnlrjdxjkmvhm7kmj0yp9df-python3.8-yq-2.11.1/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed yq-2.11.1
/private/tmp/nix-build-python3.8-yq-2.11.1.drv-0/yq-2.11.1
Finished executing pipInstallPhase
post-installation fixup
strip is /nix/store/1h9ivag16gyysxjgfwq5dfk8w6g246g7-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r39mp8gmssnlrjdxjkmvhm7kmj0yp9df-python3.8-yq-2.11.1/lib  /nix/store/r39mp8gmssnlrjdxjkmvhm7kmj0yp9df-python3.8-yq-2.11.1/bin 
patching script interpreter paths in /nix/store/r39mp8gmssnlrjdxjkmvhm7kmj0yp9df-python3.8-yq-2.11.1
Rewriting #!/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/bin/python3.8 to #!/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6
wrapping `/nix/store/r39mp8gmssnlrjdxjkmvhm7kmj0yp9df-python3.8-yq-2.11.1/bin/yq'...
Rewriting #!/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/bin/python3.8 to #!/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6
wrapping `/nix/store/r39mp8gmssnlrjdxjkmvhm7kmj0yp9df-python3.8-yq-2.11.1/bin/xq'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
script: illegal option -- c
usage: script [-adkpqr] [-t time] [file [command ...]]
builder for '/nix/store/4xy8aqbbd14zf1jw6zvav0kkijzx26s6-python3.8-yq-2.11.1.drv' failed with exit code 1
error: build of '/nix/store/4xy8aqbbd14zf1jw6zvav0kkijzx26s6-python3.8-yq-2.11.1.drv' failed
```
**Notify maintainers**

@womfoo

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
% nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (1.46 MiB download, 7.88 MiB unpacked):
  /nix/store/9m96g1w7kn13skqb9w65spivpxr03qyj-nix-info
  /nix/store/cbnj15q3s138lkvvybkdb2r685hbgjch-DarwinTools-1
  /nix/store/g10lh1d8nxgx4hfnl8rykfhvwlx0wzkr-bash-interactive-4.4-p23-dev
  /nix/store/kbhzdawssrc4n5y2hz8kglhrc84lfzdm-bash-interactive-4.4-p23-info
  /nix/store/kxfyjgs1zl7yr47v0wyfhyrz25rilq8b-bash-interactive-4.4-p23-doc
  /nix/store/swyww649l0lpvfz4lxi7rb3zw8wxgxmy-bash-interactive-4.4-p23
  /nix/store/v6yya46p98b5vp58cis6rsyz6kr5cw2j-bash-interactive-4.4-p23-man
  /nix/store/ydhy739bc8qab6fsfrs97n59pc6xzjx9-readline-7.0p5
copying path '/nix/store/kxfyjgs1zl7yr47v0wyfhyrz25rilq8b-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/cbnj15q3s138lkvvybkdb2r685hbgjch-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/kbhzdawssrc4n5y2hz8kglhrc84lfzdm-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/v6yya46p98b5vp58cis6rsyz6kr5cw2j-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/9m96g1w7kn13skqb9w65spivpxr03qyj-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/ydhy739bc8qab6fsfrs97n59pc6xzjx9-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/swyww649l0lpvfz4lxi7rb3zw8wxgxmy-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/g10lh1d8nxgx4hfnl8rykfhvwlx0wzkr-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels(ldeck): `"nixpkgs-21.03pre250093.0da76dab4c2"`
 - nixpkgs: `/Users/ldeck/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  yq
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103154
