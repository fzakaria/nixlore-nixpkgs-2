From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networking: make /etc/netgroup by default
Date: Thu, 07 Jan 2021 22:28:10 +0000
Message-ID: <108726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108726
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**I had removed the PR branch for https://github.com/NixOS/nixpkgs/pull/102870 by mistake so the PR was closed and unable to be reopened. Thus I restart a PR here. This is my fault, sorry.**

NixOS now generates an empty file `/etc/netgroup` by default. It will suppress the "`/etc/netgroup`: No such file or directory" messages from nscd.
Inspired by https://github.com/NixOS/nixpkgs/pull/68671 but I changed `config/networking.nix` instead of `services/networking/nscd.nix` since the file is not specific to glibc.

Fixes https://github.com/NixOS/nixpkgs/issues/68603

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108726
base-commit: 2032339e5bbce8a57655b8742190ecb32b7af863
