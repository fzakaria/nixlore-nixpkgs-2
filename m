From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] [21.11] Pantheon 6.0.4
Date: Thu, 25 Nov 2021 14:38:39 +0000
Message-ID: <147369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147369
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is the Pantheon backport pull request for the *elementary OS 6.0.4 Odin* release cycle.

- Backports https://github.com/NixOS/nixpkgs/pull/147216.
- Backports https://github.com/NixOS/nixpkgs/pull/147256.
- Backports https://github.com/NixOS/nixpkgs/pull/147445.
- Backports https://github.com/NixOS/nixpkgs/pull/147474.
- Backports https://github.com/NixOS/nixpkgs/pull/147697.
- Backports https://github.com/NixOS/nixpkgs/pull/147963.
 
For above PRs, no commits are excluded so far.

Related: [planned backport workflow for 6.0.4 and 6.1](https://github.com/NixOS/nixpkgs/pull/146574), [release notes per package](https://releases.elementary.io/), [6.0.x / 6.1 project board](https://github.com/orgs/elementary/projects/90).

###### Notable changes

- `elementary-onboard` should no longer crash on start (downstream issue).

###### Previous stable channel backport pull request

We didn't do backport for `release-21.05` because Pantheon 6 is a major upgrade.

- https://github.com/NixOS/nixpkgs/pull/100224

###### How to test on NixOS

> For flakes enabled system, you can also try [bobby285271/test-pantheon](https://github.com/bobby285271/test-pantheon).

1. Clone the `NixOS/nixpkgs` repository and checkout to this PR, you can use the GitHub CLI tool `gh`.
```
$ gh repo clone NixOS/nixpkgs
$ cd nixpkgs
$ gh pr checkout 147369
```

2. Save the following NixOS configuration file as `configuration.nix`, you can save the file to any directory.

```nix
{ pkgs, config, ... }: {
  environment.enableDebugInfo = true;
  services.xserver = {
    enable = true;
    layout = "us";
    desktopManager.pantheon.enable = true;
    desktopManager.pantheon.debug = true;
  };

  users.mutableUsers = false;

  users.extraUsers.test = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "test";
  };
  nixpkgs.config.allowAliases = false;

  virtualisation.qemu.options = [ "-device intel-hda -device hda-duplex" ];
  virtualisation.memorySize = 2048;
  virtualisation.diskSize = 8192;
}
```

3. Run the following command to build the packages and create a virtual machine with the above configuration. Do not forget to adjust the path to the `nixpkgs` checkout (`/path/to/nixpkgs`) and the configuration (`/path/to/configuration.nix`). It will take some time to build the packages, so grab some coffee while waiting.

```
$ env NIX_PATH=nixpkgs=/path/to/nixpkgs:nixos-config=/path/to/configuration.nix nixos-rebuild build-vm
```

4. You should see a message like this, run the command provided by the output:
```
Done. The virtual machine can be started by running /nix/store/...-nixos-vm/bin/run-nixos-vm
```

5. A QEMU virtual machine will be launched, wait for LightDM to start and login with the password `test`.

6. Test the upgrade and if you find anything wrong, please also try reproduce the issue on `master` then comment here with your findings so we can handle that properly.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147369
base-commit: a69248d0670f727f6824fcd823d32b173b9d479c
