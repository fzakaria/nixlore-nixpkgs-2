From: "sisyphushappy" <sisyphushappy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build apache-airflow fails on macOS with 22.05 and python3
Date: Mon, 15 Aug 2022 04:22:24 +0000
Message-ID: <186649.c1214601950@nixpkgs.nixlore.dev>
In-Reply-To: <186649@nixpkgs.nixlore.dev>
References: <186649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186649#issuecomment-1214601950
X-GitHub-Login: sisyphushappy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same issue on NixOS with the 22.05 channel.
```
λ ~/ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11pre398591.053fb006909`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(sisyphushapy): `"home-manager-22.05.tar.gz, nixos-22.05, nixpkgs"`
 - channels(root): `"nixos-22.05, nixos-hardware"`
 - nixpkgs: `/home/sisyphushapy/.nix-defexpr/channels/nixpkgs`
```
Build Log
```
λ ~/ nix-env -iA nixos.apache-airflow
warning: name collision in input Nix expressions, skipping '/home/sisyphushappy/.nix-defexpr/channels_root/nixos'
suggestion: remove 'nixos' from either the root channels or the user channels
installing 'apache-airflow-2.2.4'
this derivation will be built:
  /nix/store/g0zis5nak63syl43zf3fy6v0mckpw90b-python3.9-apache-airflow-2.2.4.drv
building '/nix/store/g0zis5nak63syl43zf3fy6v0mckpw90b-python3.9-apache-airflow-2.2.4.drv'...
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
unpacking source archive /nix/store/n6fjwrvnqhr30fg83kfwak5h6jghs02h-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/yamllint-config.yml
patching sources
substituteStream(): WARNING: pattern 'cattrs~=1.1, <1.7.0' doesn't match anything in file 'setup.cfg'
substituteStream(): WARNING: pattern 'colorlog>=4.0.2, <6.0' doesn't match anything in file 'setup.cfg'
substituteStream(): WARNING: pattern 'croniter>=0.3.17, <1.1' doesn't match anything in file 'setup.cfg'
substituteStream(): WARNING: pattern 'importlib_resources~=1.4' doesn't match anything in file 'setup.cfg'
substituteStream(): WARNING: pattern 'markupsafe>=1.1.1, <2.0' doesn't match anything in file 'setup.cfg'
substituteStream(): WARNING: pattern 'pyjwt<2' doesn't match anything in file 'setup.cfg'
substituteStream(): WARNING: pattern 'tenacity~=6.2.0' doesn't match anything in file 'setup.cfg'
substitute(): ERROR: file 'tests/core/test_core.py' does not exist
error: builder for '/nix/store/g0zis5nak63syl43zf3fy6v0mckpw90b-python3.9-apache-airflow-2.2.4.drv' failed with exit code 1;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/yamllint-config.yml
       > patching sources
       > substituteStream(): WARNING: pattern 'cattrs~=1.1, <1.7.0' doesn't match anything in file 'setup.cfg'
       > substituteStream(): WARNING: pattern 'colorlog>=4.0.2, <6.0' doesn't match anything in file 'setup.cfg'
       > substituteStream(): WARNING: pattern 'croniter>=0.3.17, <1.1' doesn't match anything in file 'setup.cfg'
       > substituteStream(): WARNING: pattern 'importlib_resources~=1.4' doesn't match anything in file 'setup.cfg'
       > substituteStream(): WARNING: pattern 'markupsafe>=1.1.1, <2.0' doesn't match anything in file 'setup.cfg'
       > substituteStream(): WARNING: pattern 'pyjwt<2' doesn't match anything in file 'setup.cfg'
       > substituteStream(): WARNING: pattern 'tenacity~=6.2.0' doesn't match anything in file 'setup.cfg'
       > substitute(): ERROR: file 'tests/core/test_core.py' does not exist
       For full logs, run 'nix log /nix/store/g0zis5nak63syl43zf3fy6v0mckpw90b-python3.9-apache-airflow-2.2.4.drv'.
```
