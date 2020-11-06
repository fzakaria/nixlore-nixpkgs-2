From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] linux/hardened/patches: Update again
Date: Fri, 06 Nov 2020 00:39:27 +0000
Message-ID: <102974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102974
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Reprise of #100769. 7e9c6235f163b452cb02283fafc87940a7679cbc “linux: 5.8.17 -> 5.8.18” updated the kernel without updating the corresponding linux-hardened patch. The old one no longer applies, which broke the channel-blocking test nixos.tests.latestKernel.hardened.

Update the linux-hardened patches using pkgs/os-specific/linux/kernel/update.sh.

Cc @NeQuissimus. Is there a process improvement to be made so this doesn’t happen or doesn’t block channels? It doesn’t do much good to update the kernel if the failure to apply hardening patches blocks the channel and prevents users from actually getting the kernel update.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/102974
base-commit: c1cc2459344ca3ebd224f51d2d1a08368de68ce0
