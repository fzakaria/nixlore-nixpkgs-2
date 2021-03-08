From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SIGILL in pytorch
Date: Mon, 08 Mar 2021 16:37:09 +0000
Message-ID: <115425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115425
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`wendy` can not build pytorch-lighting on staging-20.09 because of
```
/nix/store/3vvij73hlqny9lyv4bal1kaxsaqirwzv-python-imports-check-hook.sh/nix-support/setup-hook: line 9:   138 Illegal instruction     (core dumped) /nix/store/xibghivp12jgk2xrwykpxxhy8wbmr5zi-python3-3.8.8/bin/python3.8 -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ["pythonImportsCheck"].split()))'
```
This indicates that it, or a dependency, produces a binary that contains instructions that are not available on `wendy`.
It could be caused by a wrong compiler flag or some assembly code that runs unconditionally.

See  https://hydra.nixos.org/build/138503219/nixlog/1

`pytorch-metric-learning` ends with a similar failure
```
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing pytorch_metric_learning.egg-info/PKG-INFO
writing dependency_links to pytorch_metric_learning.egg-info/dependency_links.txt
writing requirements to pytorch_metric_learning.egg-info/requires.txt
writing top-level names to pytorch_metric_learning.egg-info/top_level.txt
reading manifest file 'pytorch_metric_learning.egg-info/SOURCES.txt'
writing manifest file 'pytorch_metric_learning.egg-info/SOURCES.txt'
running build_ext
ERROR:root:The testing module requires faiss. You can install the GPU version with the command 'conda install faiss-gpu -c pytorch' 
                        or the CPU version with 'conda install faiss-cpu -c pytorch'. Learn more at https://github.com/facebookresearch/faiss/blob/master/INSTALL.md
/nix/store/m2b73qq2wmxwmy6anb08nm0pxj1b2ahb-setuptools-check-hook/nix-support/setup-hook: line 4:   270 Illegal instruction     (core dumped) /nix/store/xibghivp12jgk2xrwykpxxhy8wbmr5zi-python3-3.8.8/bin/python3.8 nix_run_setup test
```
https://hydra.nixos.org/build/138492596/nixlog/1

Perhaps a good next step is to check if `pytorch` itself is binary reproducible on different hardware.

**To Reproduce**

Build `python38Packages.pytorch-lightning` on `wendy` or similar hardware, nixpkgs da851597b61e6e040309b806548f12e41bdee32c

**Expected behavior**

Build succeeds.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@tbenst
@bcdarwin
@danieldk
@teh
@thoughtpolice
@tscholak

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - python38Packages.pytorch-lightning
 - python38Packages.pytorch-metric-learning
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115425
