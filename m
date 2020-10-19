From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] relibc: fix for nix 3.0
Date: Mon, 19 Oct 2020 09:39:15 +0000
Message-ID: <101057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101057
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes error when using Nix 3.0:
```
[nix-shell:~/redoxpkgs]$ nix-build . -A redox-vm
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------- nix-build
tarball 'https://www.dropbox.com/s/33r92en0t47l1ei/redox-rust-toolchain-bin.tar.gz?dl=1' contains an unexpected number of top-level files
(use '--show-trace' to show detailed location information)
```
Ping for @jD91mZM2 who spotted this.

P.S. I love the new Nix error reporting features!

###### Things done

The toolchain tarball now extracts to one folder with all of the original folders inside of that. Note that the sha256 sum has not changed.

Once this and #95542 are merged, official nixpkgs plus overlay will be enough to build an entire Redox OS image that boots with Nixpkgs packages pre-installed into the $PATH.

Next step after that is hosting this bootstrapping binary toolchain somewhere more official.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101057
base-commit: 0a2d2f97740a1637b62ee46b9445e52c7883d704
