From: "polachok" <polachok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.twisted fails to build on darwin
Date: Wed, 06 Apr 2022 16:53:37 +0000
Message-ID: <166912.c1090489567@nixpkgs.nixlore.dev>
In-Reply-To: <166912@nixpkgs.nixlore.dev>
References: <166912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166912#issuecomment-1090489567
X-GitHub-Login: polachok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something weird is going on!

Here's linux (ubuntu), using nix-shell (patchPhase fails):
https://gist.github.com/polachok/ed3597bddd946b773d165f8f5b1cf39b

Here's the same linux, using `nix-build https://github.com/NixOS/nixpkgs/archive/941b4b8f048a383366e24c12022e99c87db09db6.tar.gz -A python39Packages.twisted --check`:

```
checking outputs of '/nix/store/ha933dh6y58i15y6qfazr7355wc3qlad-python3.9-Twisted-21.7.0.drv'...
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
unpacking source archive /nix/store/vjxb8j9kpcmzvlm9crrfc38vzzsxcn3k-Twisted-21.7.0.tar.gz
source root is Twisted-21.7.0
setting SOURCE_DATE_EPOCH to timestamp 1627461731 of file Twisted-21.7.0/setup.cfg
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
... 
```
