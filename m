From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The NixOS SD image cannot be cross-compiled
Date: Sat, 12 Dec 2020 16:38:25 +0000
Message-ID: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Neither unstable, nor 20.09 can be cross compiled to armv7. I haven't tested aarch64 recently but, a few weeks back, it was just as broken.

Packages that don't cross compile anymore:

* [x] libselinux (fixed by https://github.com/NixOS/nixpkgs/pull/98915)
* [x] btrfs-progs (fixed by https://github.com/NixOS/nixpkgs/pull/98915)
* [x] cifs-utils (fixed by https://github.com/NixOS/nixpkgs/pull/106761)
* [x] nfs-utils (fixed by https://github.com/NixOS/nixpkgs/pull/106763)
* [x] mesa (fixed by https://github.com/NixOS/nixpkgs/pull/106804)
* [x] spidermonkey_78 (https://github.com/NixOS/nixpkgs/issues/106947)
* [ ] ~~gobject-introspection (possibly fixed by https://github.com/NixOS/nixpkgs/pull/88222)~~ (still broken but has been removed from the closure)
* [x] talloc (https://github.com/NixOS/nixpkgs/issues/106953)
* [ ] [zfs](https://github.com/NixOS/nixpkgs/issues/143872)

**Additional context**
Add any other context about the problem here.

Simplest configuration.nix you should be able to build:
```Nix
{ lib, ... }:

{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix>
  ];

  nixpkgs = {
    crossSystem = lib.systems.examples.armv7l-hf-multiplatform;
    localSystem = { system = "x86_64-linux"; };
  };
}
```
(Could this become a hydra job?)

**Notify maintainers**

@Ericson2314 @matthewbauer

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106759
