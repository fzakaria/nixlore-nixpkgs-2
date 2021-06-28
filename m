From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yq: fix build
Date: Mon, 28 Jun 2021 09:57:28 +0000
Message-ID: <128490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128490
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build fails to apply patch:
```
unpacking source archive /nix/store/9s9pi3scf0q7naxh02dxvl1m45h4g65h-yq-2.12.2.tar.gz
source root is yq-2.12.2
setting SOURCE_DATE_EPOCH to timestamp 1623619990 of file yq-2.12.2/setup.cfg
patching sources
applying patch /nix/store/gl30lnglcs7q68839wv28xn3m04x2fjw-jq-path.patch
patching file test/test.py
Hunk #1 succeeded at 105 (offset -7 lines).
patching file yq/__init__.py
Hunk #1 FAILED at 146.
1 out of 1 hunk FAILED -- saving rejects to file yq/__init__.py.rej
builder for '/nix/store/jjzwbm6gjkwn1kld9xrvnfj7mnv5vgmx-python3.8-yq-2.12.2.drv' failed with exit code 1
error: build of '/nix/store/jjzwbm6gjkwn1kld9xrvnfj7mnv5vgmx-python3.8-yq-2.12.2.drv' failed
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128490
base-commit: 536cb54f81045ab9658feb70fe5128d5f3086400
