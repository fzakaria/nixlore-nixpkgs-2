From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmpi: build fails on aarch64-darwin
Date: Mon, 21 Jun 2021 00:01:38 +0000
Message-ID: <127608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127608
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm on a mission to get `gdal` (and thence `postgis`) compiling on M1 Macs, and having fixed `hdf4`, the next stumbling block is `openmpi` 4.1.1. Sadly, the build fails with `checking size of Fortran CHARACTER... configure: WARNING: Could not determine size of CHARACTER`, presumably related to `gfortran`.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build --argstr localSystem aarch64-darwin -A openmpi`

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
```
checking to see if Fortran compilers need additional linker flags... none
checking  external symbol convention... single underscore
checking if C and Fortran are link compatible... yes
checking to see if Fortran compiler likes the C++ exception flags... skipped (no C++ exceptions flags)
checking to see if mpifort compiler needs additional linker flags... -Wl,-commons,use_dylibs
checking if Fortran compiler supports CHARACTER... yes
checking size of Fortran CHARACTER... configure: WARNING: Could not determine size of CHARACTER
configure: WARNING: See config.log for details
configure: error: Cannot continue
builder for '/nix/store/rnm0zh3klzh8i5n7llppncpa2rr0ifwp-openmpi-4.1.1.drv' failed with exit code 1
cannot build derivation '/nix/store/94l8ii0kr5pl9l9ahirwwvz2szq2m20p-netcdf-4.7.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kn1kaph2gkqd6rc1769mqv1i49r3kk67-gdal-3.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kn1kaph2gkqd6rc1769mqv1i49r3kk67-gdal-3.2.2.drv' failed
```
**Additional context**

This works fine when built for x86_64 on the same machine.

**Notify maintainers**

@markuskowa

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(steve): `"darwin, nixpkgs-21.11pre295944.0747387223e"`
 - nixpkgs: `/Users/steve/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - openmpi
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127608
