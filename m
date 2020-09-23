From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ponyc: update 0.38.1
Date: Wed, 23 Sep 2020 22:20:46 +0000
Message-ID: <98598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses #98376

###### Motivation for this change
ponyc had been stalled at v0.33.2 for a while for three reasons:

1. The buildsystem had been changed from make to cmake
2. A bug was discovered in LLVM 9.x which caused SIGSEGV in the test suite.  The fix has been applied to LLVM upstream but is in the 10.x and master branch.  Since ponyc currently uses 9.x, the build requires a patched+fixed llvm **for the build only**
3. The additional complexity of the (temporary) build-system in use was a real pain to integrate into a nix package.

I believe I have finally tamed this beast.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Note - I do not own a Mac so I'm going to be reliant on hydra to test against that platform.

Thanks!

(This is a redo of #98568 after I squashed that commit into a mess of 7 commits I couldn't fix - my apologies).

cc: @evanjs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98598
base-commit: 684d5d27136f154775c95005dcce2d32943c7c9e
