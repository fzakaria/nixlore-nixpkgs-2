From: "colinxs" <colinxs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Extend writeShellScript and friends
Date: Wed, 19 May 2021 01:55:30 +0000
Message-ID: <123608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123608
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

From [this discussion](https://github.com/nix-community/home-manager/issues/2015) over at home-manager it came up that it would be useful to extend `writeShellScript` to provide both executable and non-executable variants (`writeShellScript` and `writeShellText`, resp.), and to support additional shells (e.g. `writeZSHScript` and `writeZSHText`).

The motivation for this change is taken from home-manager where a large number of modules generate shell text (e.g. .bashrc) or scripts. Making sure these files are correct is critical to avoiding a corrupted system (the other day I had to jump into the terminal and debug a broken .profile). These files may or may not be executable and run in a variety different shells. The same issue arises for NixOS modules. We discussed adding these functions in home-manager, but thought nixpkgs would be a better home.

This PR is just a sketch as I wasn't sure how the bootstrapping worked in pkgs/top-level/stage.nix and because there's a significant amount of duplication in its current form.

I figured I'd solicit feedback before cleaning things up.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123608
base-commit: b76684aff76b2174cfb31aabacf1763b7835cdd7
