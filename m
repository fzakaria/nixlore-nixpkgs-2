From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/bitwarden_rs: add test
Date: Sun, 07 Jun 2020 09:09:52 +0000
Message-ID: <89729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89729
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

The bitwarden ecosystem is currently untested in NixOS, and the server (bitwarden-rs) is somewhat important for those that rely on it.

This test provides coverage for all three database backends of `bitwarden_rs`, as well as `bitwarden_rs-vault` under Firefox and `bitwarden-cli`. The electron client `bitwarden` remains untested.

My original goal was to just use the cli, but it does not support account creation, so I ended up using webdriver to interact with the web UI. This approach is borrowed from nixos/tests/nginx-etag.nix. I expect that this will break at some point if the web UI is heavily modified -- I have added myself as maintainer to signal my intention to fix breakages.

As I note in a comment, the same tests should work without modification on the official bitwarden server, if we ever package that. (#51212).

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89729
base-commit: 0436b987539b5447cadd1ea9c1eaea52b27a9be2
