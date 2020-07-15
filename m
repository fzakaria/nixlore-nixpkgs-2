From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aerc: patch accounts.conf open permissions error
Date: Wed, 15 Jul 2020 13:31:06 +0000
Message-ID: <93178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Blocks home-manager config implementation, see
https://github.com/rycee/home-manager/pull/1376 and
https://lists.sr.ht/~sircmpwn/aerc/%3C20200709211658.19070-1-me%40svmhdvn.name%3E

###### Things done
If the accounts.conf file contains secrets, it shouldn't be readable
to anyone except the owner of the file. Previously, aerc exits with an
error if this file is readable to other users, even if there are no
secrets in the file. This commit changes that behaviour to the
following:
- Print a warning if the accounts.conf file is readable to other users

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93178
base-commit: 4af55b773f2e680a0450ce5f31b24c2794b96ae0
