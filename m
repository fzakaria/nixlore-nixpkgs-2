From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] linux/hardened/patches: Update
Date: Fri, 16 Oct 2020 22:48:05 +0000
Message-ID: <100769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100769
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

These commits updated the kernel without updating the corresponding linux-hardened patches. The old ones no longer apply, which broke the channel-blocking tests nixos.tests.hardened and nixos.tests.latestKernel.hardened.

* bf540edc5dd4f5b0962bace7dfc145de41d0c05c linux: 5.8.14 -> 5.8.15
* 46e2758200d69f26b6fe39e91f6ad55b8a524d1c linux: 5.4.70 -> 5.4.71
* 6f4ad8b16c07c6f1be3089404b5191b8786e345f linux: 4.19.150 -> 4.19.151
* cd85afd0eb4d967dbdad3c203b9a45570cdbd1a1 linux: 4.14.200 -> 4.14.201

Update the linux-hardened patches using pkgs/os-specific/linux/kernel/update.sh.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100769
base-commit: daa8f666484593bdadc252f7403f912451d83c39
