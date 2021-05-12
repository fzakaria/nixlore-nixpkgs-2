From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Ansible 2.10
Date: Wed, 12 May 2021 02:56:53 +0000
Message-ID: <122670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Updates ansible to 2.10 (`python3Package.ansible-base`)
- Updates ansible_2_9 to 2.9.21 (`python3Packages.ansible` for `ansible<3.0`)
- Drops ansible_2_8 (EOL)
- Packaged `ansible==3.4.0` (collections) as `ansible-collections`, because we still rely on `python3Packages.ansible` for `ansible_2_9`, the upstream made a mess.
- Packaged all missing dependencies for collections maintained by the upstream (`ansible.{netcommon,posix,utils,windows}`), as well as those for junos and netbox collections, which I use personally for work
- And one more fun fact: Ansible 2.11 will be `ansible-core` :facepalm:

Supersedes #118290, #100147.

###### Things done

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122670
base-commit: 48c25a9eaf149527c0c5d12ddfd91e39a520b522
