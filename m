From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloud-init has 3 failing tests on unstable, causing builds to fail
Date: Thu, 22 Jul 2021 15:20:06 +0000
Message-ID: <131098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131098
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
cloud-init has 3 failing tests on unstable, causing builds to fail. This is possibly related to the Python 3.9 upgrade.
```
>       assert {'primary': expected} == ret
E       AssertionError: assert {'primary': [...ke-1/ubuntu']} == {'primary': [...ake1/ubuntu']}
E         Differing items:
E         {'primary': ['http://fk-fake-1/ubuntu']} != {'primary': ['http://fkfake1/ubuntu']}
E         Use -v to get the full diff
```
[nix-build--TestRunNixosUnstable.txt](https://github.com/NixOS/nixpkgs/files/6863359/nix-build--TestRunNixosUnstable.txt)

**To Reproduce**
Steps to reproduce the behavior:
1. try using cloud-init on unstable

**Expected behavior**
cloud-init is pulled from hydra's cache

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.11pre301044.87807e64a5e (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre301044.87807e64a5e, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: cloud-init
# a list of nixos modules affected by the problem
module: cloud-init
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131098
