From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: recompile bytecode for reproducibility
Date: Fri, 12 Jun 2020 21:06:12 +0000
Message-ID: <90208.c643483134@nixpkgs.nixlore.dev>
In-Reply-To: <90208@nixpkgs.nixlore.dev>
References: <90208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90208#issuecomment-643483134
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pycrypto` is not building:
```
$ nix-build . -A pkgs.python37Packages.pycrypto
these derivations will be built:
  /nix/store/rb8djlzgnm3sb3l56z8976rnw8w3x8yq-python3.7-pycrypto-3.9.7.drv
building '/nix/store/rb8djlzgnm3sb3l56z8976rnw8w3x8yq-python3.7-pycrypto-3.9.7.drv'...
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
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
installing to build/bdist.linux-x86_64/wheel
running install
running install_egg_info
running egg_info
creating pycrypto.egg-info
writing pycrypto.egg-info/PKG-INFO
writing dependency_links to pycrypto.egg-info/dependency_links.txt
writing requirements to pycrypto.egg-info/requires.txt
writing top-level names to pycrypto.egg-info/top_level.txt
writing manifest file 'pycrypto.egg-info/SOURCES.txt'
reading manifest file 'pycrypto.egg-info/SOURCES.txt'
writing manifest file 'pycrypto.egg-info/SOURCES.txt'
Copying pycrypto.egg-info to build/bdist.linux-x86_64/wheel/pycrypto-3.9.7-py3.7.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/pycrypto-3.9.7.dist-info/WHEEL
creating 'dist/pycrypto-3.9.7-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'pycrypto-3.9.7.dist-info/METADATA'
adding 'pycrypto-3.9.7.dist-info/WHEEL'
adding 'pycrypto-3.9.7.dist-info/top_level.txt'
adding 'pycrypto-3.9.7.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/dist /build
Processing ./pycrypto-3.9.7-py3-none-any.whl
Requirement already satisfied: pycryptodome in /nix/store/6qjnk13bsxhcqgbqw1qsz1y0l8cxh5bv-python3.7-pycryptodome-3.9.7/lib/python3.7/site-packages (from pycrypto==3.9.7) (3.9.7)
Installing collected packages: pycrypto
Successfully installed pycrypto-3.9.7
/build
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gjch87j13jcx1kbazjsl8rxzvywr8fwf-python3.7-pycrypto-3.9.7
strip is /nix/store/bh3r88sv8wckwmfyhjxbqmxcha0hrm8h-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gjch87j13jcx1kbazjsl8rxzvywr8fwf-python3.7-pycrypto-3.9.7/lib
patching script interpreter paths in /nix/store/gjch87j13jcx1kbazjsl8rxzvywr8fwf-python3.7-pycrypto-3.9.7
checking for references to /build/ in /nix/store/gjch87j13jcx1kbazjsl8rxzvywr8fwf-python3.7-pycrypto-3.9.7...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
pythonRecompileBytecodePhase
*** Error compiling '/nix/store/6xmiwapzvgx4a444b9qaz5ldfv2jqw1c-python3-3.7.7/lib/python3.7/site-packages/sitecustomize.py'...
PermissionError: [Errno 13] Permission denied: '/nix/store/6xmiwapzvgx4a444b9qaz5ldfv2jqw1c-python3-3.7.7/lib/python3.7/site-packages/__pycache__/sitecustomize.cpython-37.opt-2.pyc.140737341708784'
builder for '/nix/store/rb8djlzgnm3sb3l56z8976rnw8w3x8yq-python3.7-pycrypto-3.9.7.drv' failed with exit code 123
error: build of '/nix/store/rb8djlzgnm3sb3l56z8976rnw8w3x8yq-python3.7-pycrypto-3.9.7.drv' failed
```
