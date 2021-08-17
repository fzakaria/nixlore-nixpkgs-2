From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] helmfile: bugfix sha256 for v0.140.0
Date: Tue, 17 Aug 2021 03:14:57 +0000
Message-ID: <134387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134387
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Current build of helmfile v0.140.0 fails with mismatched sha256 message
```
error: hash mismatch in fixed-output derivation '/nix/store/q5i07b9i56l1r1x91bn4lwlrdgl3vv83-source.drv':
         specified: sha256-Y1BlvUudxEZ1G893dwYU+R6k2QAYohx4+0yysYaUM0E=
            got:    sha256-D9CyJE6/latz4541NfOtvKy+kui3CVmD483SkdEJzyU=
error: 1 dependencies of derivation '/nix/store/n3yzzsmg45b2prrdzf82543d80py1gg7-helmfile-0.140.0.drv' failed to build
```
###### Things done

Aside from getting the hash from error message, I used `nix-prefetch-git` utility
```bash
nix hash to-sri --type "sha256" $(nix-prefetch-git --url https://github.com/roboll/helmfile --rev v0.140.0 2>/dev/null | jq -r '.sha256')
```to get `sha256-D9CyJE6/latz4541NfOtvKy+kui3CVmD483SkdEJzyU=`

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134387
base-commit: 70dc433f2eb84cc7ed848a30feaa5aab5890d23c
