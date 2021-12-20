From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/kubernetes: actually set containerd to use systemd cgroups
Date: Mon, 20 Dec 2021 11:27:40 +0000
Message-ID: <151410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151410
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When using kubernetes, kubelet and containerd are configured to use systemd cgroups as the runtime but the containerd configuration is wrong and doesn't actually use systemd cgroups. The correct configuration is listed in the [kubernetes documentation](https://kubernetes.io/docs/setup/production-environment/container-runtimes/#containerd-systemd). The correct option can also be seen in `containerd config default`

Without this setting, kubernetes pods get put into cgroups under `system.slice`. You can see this in `systemctl status`. They should be going into `kubepods.slice` which kubelet specifically sets up for the pods (for memory limits and the like).

See also this somewhat related issue https://github.com/containerd/containerd/issues/4900#issuecomment-756085464

###### Things done

 * Fixed containerd config to actually use systemd cgroups.
 * Reverted https://github.com/NixOS/nixpkgs/pull/138125 as I believe this fixes the underlying issue (would like confirmation from @juselius though). 
 * Removed a workaround in tests added in https://github.com/NixOS/nixpkgs/pull/128546 that were probably failing because of wrong cgroups. The flags added here seem to disable systemd cgroups.

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151410
base-commit: e0e8ca98c71b464f94c1566dedcf076c11ee9b6b
