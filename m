From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mpd: conditionally provision required directories with StateDirectory
Date: Sat, 12 Dec 2020 00:44:04 +0000
Message-ID: <106697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106697
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- current state isn't very reproducible when `stateDir` deviates from the expected value (`/var/lib/mpd`)... also we don't have the ability to understand what the filesystem looks in order to make the right choices
  - maybe the user has network mounted drives we don't know about
  - maybe the user is using btrfs subvolumes
  - maybe something else you never considered
- modules make too many assumptions about `stateDir`, resulting in various permissions issues:
  - https://github.com/NixOS/nixpkgs/issues/80827
  - https://github.com/NixOS/nixpkgs/issues/81910
  - https://discourse.nixos.org/t/nixpkgs-policy-as-for-systemd-prestart-setup-scripts-vs-systemd-tmpfiles/5839/7
- when given arbitrary paths `systemd.tmpfiles.rules` generally doesn't behave as most users would expect
  - `[ "d /a foo foo" "d /a/b/c foo foo" ]` produces an error (rightfully so) because `/a/b` would be owned by `root:root`
- in conclusion: it is great when NixOS "just works" because of defaults, but in the case of user customization we should push some of the work onto the user for maximum flexibility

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
GitHub: https://github.com/NixOS/nixpkgs/pull/106697
base-commit: c60bf872c4adf69f6e675903cda0de95abbd74f2
