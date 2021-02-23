From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: Enable smbd support by default.
Date: Tue, 23 Feb 2021 02:59:26 +0000
Message-ID: <114064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114064
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Shared folders with Windows guests are an important feature for both desktop and server environments.

#41615 fixed the support, this enables it by default; it took me hours to figure out why this feature, which is expected to be working according to the qemu manual, didn't work out of the box on NixOS.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

CC @eqyiel @xeji from #41615

Slightly related, for my memory: I also just submitted this fix to qemu upstream, which is required to make it work well on current Samba: https://github.com/nh2/qemu/commit/de30898a738bd073593d20930496ef63e54d62a3

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114064
base-commit: 14d30734ff7eed1d8199acb60c7c7be92ba0b545
