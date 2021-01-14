From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Shrink the ZFS closure by making mail support optional
Date: Thu, 14 Jan 2021 08:02:44 +0000
Message-ID: <109345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109345
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes https://github.com/NixOS/nixpkgs/issues/83865.
```sh
# in a nixpkgs checkout
$ nix why-depends -f. zfs mariadb-connector-c
'/nix/store/7s4kkijwv4wd3sl6jgn20yjai8zvini6-zfs-user-2.0.0' does not depend on '/nix/store/1h8r94mfhlfqd2wxqqnzff5rhjbrpimf-mariadb-connector-c-3.1.8'

$ nix why-depends -f. zfs openssl.dev
'/nix/store/7s4kkijwv4wd3sl6jgn20yjai8zvini6-zfs-user-2.0.0' does not depend on '/nix/store/vrsxvbphmqnhz8fww6zv0fa5fi8xipy3-openssl-1.1.1i-dev'

$ nix why-depends -f. zfs mailutils
'/nix/store/7s4kkijwv4wd3sl6jgn20yjai8zvini6-zfs-user-2.0.0' does not depend on '/nix/store/yjj734x773ydfkz1qx1z640nni1gd9bm-mailutils-3.10'

# in my system flake
$ nixos-rebuild build --flake .#bootstrap &>/dev/null && nix why-depends ./result nixpkgs#openssl.dev
'/nix/store/y4mjgvnvrpjhkiz4kkla2m4pckmb399x-nixos-system-scadrial-21.03.20210113.dirty-cosmere' does not depend on '/nix/store/vrsxvbphmqnhz8fww6zv0fa5fi8xipy3-openssl-1.1.1i-dev
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

There's probably a better way to do this, but at least this gets the ball rolling / starts the conversation. Pinged all the people who participated in the original issue.

**TODO:** write docs?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109345
base-commit: 70bfc7deb98073df9438772820baf6a9db0ae4db
