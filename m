From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dockerTools: Allow omitting all store paths
Date: Wed, 26 May 2021 13:33:51 +0000
Message-ID: <124494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124494
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This odd "feature" is part of an improvement for docker-based docker-based tooling that takes advantage of the host nix store; primarily [arion](https://github.com/hercules-ci/arion).

Not having to write store paths speeds up build and deployment significantly, when an appropriate nix store is provided in an alternative way, such as a bind mount.

###### Context

Previously arion used a custom base image when this optimization was enabled, but that broke when the customization layer or the config had significant differences.
Because with cgroupsv2 we can't run systemd in docker anymore, we need to use podman as a backend instead, if you want to run NixOS-based containers. Podman _does_ officially support systemd inside its runtime, but it requires a `Cmd` to be `/usr/sbin/init`. Otherwise its cgroupsv2/systemd compatibility logic does not trigger, breaking the container.
Considering how important the `useHostStore` optimization is for arion, the change in this PR matters a lot.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124494
base-commit: 11e02bd01d0a9991ac82c2adf77d4bff6e1bce1f
