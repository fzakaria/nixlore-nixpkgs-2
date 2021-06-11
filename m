From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add parsec gaming (desktop streaming)
Date: Fri, 11 Jun 2021 10:05:35 +0000
Message-ID: <126581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126581
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# About

**Not currently working**. Could use some help here!

I found some dependent libraries from unpacking the deb file (control file)
```
Source: no
Package: parsec
Maintainer: Parsec <founders@parsec.tv>
Section: misc
Priority: optional
Standards-Version: 3.9.8
Architecture: amd64
Description: Simple, low-latency game streaming.
Homepage: http://parsecgaming.com/
Depends: libc6 (>= 2.17),
  libgcc1 (>= 1:3.0),
  libgl1-mesa-glx | libgl1,
  libsm6,
  libstdc++6 (>= 5.2),
  libx11-6,
  libxxf86vm1
Version: 150-28
```
Parsec also [document the libraries required](https://support.parsec.app/hc/en-us/articles/115003477771-Using-Parsec-With-other-Linux-Distros) for use on other distributions.

I've tried using `patchelf` to get this to work. Doing so fixed any "file not found" errors but I'm immediately getting an exit code `2` when running

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126581
base-commit: 33968c426b1c91e8a330540c8b430c04df9cd818
