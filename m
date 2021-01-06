From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.tensorflow-bin_2 fails to install with the updated gast
Date: Wed, 06 Jan 2021 21:12:28 +0000
Message-ID: <108614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108614
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
tensorflow-bin_2 wants gast-3.2.0 due to https://github.com/jonringer/nixpkgs/blob/master/pkgs/development/python-modules/tensorflow/2/bin.nix#L101 but gast has been updated to 3.3.0 so tensorflow refuses to install:

```
Processing ./tensorflow_cpu-2.1.0-cp37-cp37m-manylinux2010_x86_64.whl
Requirement already satisfied: termcolor>=1.1.0 in /nix/store/phwm3qd5garzxn55g04vfcs638xy0jhd-python3.7-termcolor-1.1.0/lib/python3.7/site-packages (from tensorflow-cpu==2.1.0) (1.1.0)
ERROR: Could not find a version that satisfies the requirement gast==0.3.2 (from tensorflow-cpu)
ERROR: No matching distribution found for gast==0.3.2
builder for '/nix/store/4ssvyh2in0sganx3ljj2a292ayfh36lc-python3.7-tensorflow-2.1.0.drv' failed with exit code 1
```

**To Reproduce**
```
nix-shell -p python37Packages.tensorflow-bin_2
```
**Notify maintainers**
@jyp @abbradar @cdepillabout

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1160.11.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.9 (Maipo)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.03pre261451.f53c431645d"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - pythonPackages.tensorflow-bin_2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108614
