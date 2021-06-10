From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild: Pass flakes flags when doing local flakes build
Date: Thu, 10 Jun 2021 17:52:40 +0000
Message-ID: <126513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126513
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Make local --flake builds work without relying on nix.conf again.

This fixes a regression introduced in 456aa2db499409ab500d98c464b3321d4b7cecc3 in https://github.com/NixOS/nixpkgs/pull/119540 of the don't-depend-on-nix.conf functionality introduced in c6a3a0f4f59bc6b2cc24aa1f4d6572906c95e9b9 in https://github.com/NixOS/nixpkgs/pull/95194 .

@chvp @domenkozar @ju1m

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126513
base-commit: 0fe6e98a780eb71c109d3c526ad95d2c996ca020
