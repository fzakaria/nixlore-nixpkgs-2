From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockertools: sort tar-members by name for reproducibility
Date: Thu, 18 Feb 2021 09:22:13 +0000
Message-ID: <113572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113572
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The customisation (final) layer that buildLayeredImage produces is currently not reproducible.
The reason is that tar-member ordering vary. Depedending on the filesystem used, the default order might be inode-based, or just "random".

On my system at least, the problem can be demonstrated by re-building the customisation layer ( on nixpkgs-unstable ):
```
nix-build $(nix-store -qR $(nix-store -qd $(nix-build '<nixpkgs>' -A dockerTools.examples.bashLayeredWithUser)) | grep customisation-layer)

nix-build $(nix-store -qR $(nix-store -qd $(nix-build '<nixpkgs>' -A dockerTools.examples.bashLayeredWithUser)) | grep customisation-layer) --check
```
Sorting tar-members by name seems to restore determinism.

cc @utdemir @srhb

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113572
base-commit: 88eb9ce528cb175fcf9c05ce1020a846b4153343
