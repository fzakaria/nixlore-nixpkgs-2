From: "rraval" <rraval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gfshare: init at 2.0.0
Date: Thu, 20 May 2021 03:07:12 +0000
Message-ID: <123762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123762
X-GitHub-Login: rraval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

gfshare is one of the few [FOSS implementations of Shamir Secret Sharing](https://security.stackexchange.com/a/5428), which in itself is a low level cryptographic operation that securely splits a file into `m` shares. The original file can be recovered by combining any `n` shares, where `n` can be smaller than `m`.

This secret sharing primitive can then be used to build a variety of cryptographic protocols that require n-of-m coordination.

[Ubuntu has provided this package since at least 2011](https://launchpad.net/ubuntu/+source/libgfshare/1.0.5-1).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123762
base-commit: 2a6db4c056b66006804ec39d4185363d1d5f9658
