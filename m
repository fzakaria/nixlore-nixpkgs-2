From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdal is broken because optional dependency hdf4 is broken
Date: Sun, 03 Jan 2021 19:17:06 +0000
Message-ID: <108340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108340
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
hdf4 no longer builds in nixpkgs unstable. It looks like something's changed in the compiler or glibc meaning that non-standard types such as `uint32` are no longer available in the global namespace. It is in ['maintenance mode' / deprecated upstream](https://portal.hdfgroup.org/display/HDF4/HDF4). Not sure if this will be fixable or whether we should consider dropping hdf4 / making hdf4 optional for packages such as gdal where it is an optional dependency upstream but a required dependency in nixpkgs.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A gdal`

**Notify maintainers**
@knedlsepp @MarcWeber

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.0-rc5, NixOS, 21.03.git.4648938bb44M (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.03.git.0c1c18c"`
 - nixpkgs: `/home/thrall/nixpkgs`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: hdf4 gdal mapnik
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108340
