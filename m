From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arm-embedded: make gcc multi-lib (arm32 + thumb)
Date: Sat, 30 Jan 2021 16:11:20 +0000
Message-ID: <111321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111321
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
gcc lacked a thumb version of `crtbegin.o`
newlib lacked a thumb version of everything

###### Things done
tested the resulting binaries with the expr&commands in https://gist.github.com/cleverca22/9cb66a1182fba1d660bf1b970437fb7b
confirmed that its no longer leaking arm32 opcodes into an elf binary meant for a thumb-only cpu
###### todo:
get the newlib multilib build properly into the linker search path, i need to manually add a `-L` flag for it currently (see the above gist)
i suspect this change will also break x86 32+64bit multilib

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111321
base-commit: 64e47786944359c4ab170c7307e1b77d2ee39b5c
