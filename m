From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/41] Use curl --fail in NixOS tests
Date: Wed, 16 Sep 2020 18:10:18 +0000
Message-ID: <98119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98119
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Many tests use `machine.succeed("curl ...")` to poke the software under test.  This does not do what it reads like.  Without the `--fail` flag, `curl` exits successfully even if the request returned a failure status (404, 500, etc.).

Tests should pretty much always use `curl --fail`.

This PR adds `--fail` to all the tests that still pass after doing so.  (Tests that are broken at HEAD and tests for which adding `--fail` introduces breakage are omitted.)

This makes the tests work as the test authors probably intended.

This provides many more examples of correct usage in the NixOS tests, so folks adding tests in the future have good examples to borrow from.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98119
base-commit: 4ecaf7ef3a65cffac09cf55235fb99b4c19befe0
