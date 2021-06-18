From: "IndianBoy42" <IndianBoy42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librealsense (and related python packages) unsupported on aarch64
Date: Fri, 18 Jun 2021 14:48:09 +0000
Message-ID: <127363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127363
X-GitHub-Login: IndianBoy42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
librealsense cannot be built on/for aarch64-linux. I see that the derivation says it is not supported on aarch64-linux but I also know it is possible to compile the library normally on that platform as I have done it before. So I think its just a problem with the derivation for now.

I am willing to help in the work to fix the recipe, and test the fixes, but I am relatively new to the nix language and build system. I have attached the error message I get, could someone point me in the direction I should be looking to fix it?

**To Reproduce**
Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.python38Packages.pyrealsense2WithCuda`

**Screenshots**
```
# Lots of Build Output, and then
atk/meson.build:161: WARNING: Keyword argument "requires" defined multiple times.
WARNING: This will be an error in future Meson releases.
Configuring atkversion.h using configuration
Did not find pkg-config by name 'pkg-config'
Found Pkg-config: NO
WARNING: Could not detect glib version, assuming 2.54. You may get build errors if your glib is older.
Program glib-genmarshal found: YES (/nix/store/d9zs9xg86lhqjqni0v8h2ibdrjb57fn4-glib-2.68.2-dev/bin/glib-genmarshal)
Program glib-mkenums found: YES (/nix/store/d9zs9xg86lhqjqni0v8h2ibdrjb57fn4-glib-2.68.2-dev/bin/glib-mkenums)
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency gobject-introspection-1.0 found: NO

atk/meson.build:138:2: ERROR: Pkg-config binary for machine MachineChoice.BUILD not found. Giving up.
```
**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@brian-dawn

**Metadata**
```
  /nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info
copying path '/nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-7614-generic, Pop!_OS, 20.10`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels($USER): `"nixpkgs-21.11pre295576.4b7c8d538e1"`
 - nixpkgs: `/home/$USER/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127363
