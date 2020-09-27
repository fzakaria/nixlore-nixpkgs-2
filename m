From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hydra-unstable: 2020-09-02 -> 2020-10-20
Date: Sun, 27 Sep 2020 21:57:04 +0000
Message-ID: <98973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98973
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* Updates `nixUnstable` and `hydra-unstable` to their latest revisions:

  `hydra-unstable` would require at least https://github.com/NixOS/hydra/pull/815 to fix declarative jobsets. Also applying https://github.com/NixOS/hydra/pull/818 to get it working with the very latest `nixUnstable` (instead of just the one in hydra's `flake.lock`)

* Removed the upgrade path from older Hydra versions due to a schema change:

   Originally implemented in https://github.com/NixOS/nixpkgs/pull/83600 this was used to guide users of Hydra through the DB migration that was necessary after some changes back in February.

  (**Note:** this should **NOT** be backported to 20.09!)

**Note:** I didn't add support for LDAP authentication for Hydra yet, if someone wants to help out, that would be great :)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98973
base-commit: c4b26e702044dbf40f8236136c099d8ab6778514
