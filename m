From: "dansteeves68" <dansteeves68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build apache-airflow fails on macOS with 22.05 and python3
Date: Sun, 14 Aug 2022 12:39:45 +0000
Message-ID: <186649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186649
X-GitHub-Login: dansteeves68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

With file shell.nix
```
{ pkgs ? import <nixpkgs> { }, v ? "3" }:
let
  pv = "python${v}";
  python-with-packages = pkgs.${pv}.withPackages (p:
    with p; [
      apache-airflow
    ]);
in pkgs.mkShell {
  buildInputs = [ python-with-packages ];
  shellHook = ''
    PYTHONPATH=${python-with-packages}/${python-with-packages.sitePackages}
  '';
}
```
Run command
```
➜  nix-shell -I nixpkgs=channel:nixos-22.05 --argstr v 3
```
### Build log
```
➜   nix-shell -I nixpkgs=channel:nixos-22.05 --argstr v 3 
these 2 derivations will be built:
  /nix/store/4fd3bn78j6wxndkp0ibq46w8g638fn28-python3.9-apache-airflow-2.2.4.drv
  /nix/store/rzfx9pzjaynm1bgp6skica00hbiliyl9-python3-3.9.13-env.drv
building '/nix/store/4fd3bn78j6wxndkp0ibq46w8g638fn28-python3.9-apache-airflow-2.2.4.drv'...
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
error: builder for '/nix/store/4fd3bn78j6wxndkp0ibq46w8g638fn28-python3.9-apache-airflow-2.2.4.drv' failed with exit code 1;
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
       For full logs, run 'nix log /nix/store/4fd3bn78j6wxndkp0ibq46w8g638fn28-python3.9-apache-airflow-2.2.4.drv'.
error: 1 dependencies of derivation '/nix/store/rzfx9pzjaynm1bgp6skica00hbiliyl9-python3-3.9.13-env.drv' failed to build
```
### Additional context

Nothing else to add. Open to questions.

### Notify maintainers

@mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
➜   nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(c079373): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186649
