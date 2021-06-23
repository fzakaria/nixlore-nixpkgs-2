From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nix-daemon: set build machine scheme to SSH
Date: Wed, 23 Jun 2021 19:52:03 +0000
Message-ID: <127949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127949
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently in NixOS's `nix.buildMachines` if a remote builder is set up such that its URI starts with `remote`, `local`, or `auto`, trying to use it as remote builder fails, giving a message like the following:
```
cannot build on 'remote-builder@castor': error: don't know how to open Nix store 'remote-builder@castor'
```
I encountered this when trying to set up a remote builder like this: `nix.buildMachines = [{ hostName = "castor"; sshUser = "remote-builder"; system = "x86_64-linux"; }];`.

Digging deeper I found [Nix expects machine URIs to have a scheme](https://github.com/NixOS/nix/blob/323e5450a1a6e4eb97ba1c9aeba195187cfaff37/src/libstore/machines.cc#L18-L27), with Nix using a heuristic-based fallback that causes the mentioned prefixes to fail here.

As the docs for `nix.buildMachines` indicate it is intended specifically for SSH, the fix is to add the `ssh://` scheme. This technically is a breaking change, as e.g. `nix.buildMachines = [{ hostName = "ssh-ng://example.com"; }, { hostName = "local?root=/tmp/nix"; }];` currently works.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127949
base-commit: 2ed84aa0f2103851abfa88595a20b9b38344203b
