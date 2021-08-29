From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install-tools: Fix handling of the -I flag
Date: Sun, 29 Aug 2021 20:43:14 +0000
Message-ID: <136124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136124
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Propose to fix a bug in nixos-install(8) in which the `-I nixos-config=/path/to/configuration.nix` command line argument gets ignored. Resolves #131975

The proposed change alters the handling of the `nixos-config=...` definition as follows (written in pseudo code):
```
if NIXOS_CONFIG is empty; then
    if `-I nixos-config=/path/to/configuration.nix`; then
        NIXOS_CONFIG=/path/to/configuration.nix
    fi
fi
if NIXOS_CONFIG is empty; then
    NIXOS_CONFIG=$mountPoint/etc/nixos/configuration.nix
fi
```
One open question remains: Which definition of `nixos-config=...` should take precedence if one would call the script with both `NIXOS_CONFIG=...` and `-I nixos-config=...`, i.e.
```
NIXOS_CONFIG=/path/to/configuration.nix nixos-install -I nixos-config=/path/to/other/configuration.nix
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136124
base-commit: c6fddf393209d9a5c2dafb337aeda61b47c147c6
