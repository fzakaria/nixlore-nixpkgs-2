From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/79] Pantheon 6.0.2
Date: Fri, 16 Jul 2021 15:55:27 +0000
Message-ID: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- elementary OS 6.0 Odin has been released on 10 August, 2021. [Read the announcement](https://blog.elementary.io/elementary-os-6-odin-released/).
- elementary OS 6.0.1 Odin has been released on 31 August, 2021. [Read the announcement](https://blog.elementary.io/elementary-os-6-odin-updates-august-2021/).
- elementary OS 6.0.2 Odin release cycle has started.
- Closes #121847.
- Closes #83917.
- Closes #83916.
- Closes #116393.
- Fixes #100444.
- Fixes #120765.
- Fixes #100434.

Related: [release notes per package](https://releases.elementary.io/), [6.0 project board](https://github.com/orgs/elementary/projects/55), [6.0.x / 6.1 project board](https://github.com/orgs/elementary/projects/90).

###### Previous major updates

- https://github.com/NixOS/nixpkgs/pull/73781
- https://github.com/NixOS/nixpkgs/pull/69052
- https://github.com/NixOS/nixpkgs/pull/48637

###### Notable changes

- All Pantheon components have been bumped to their latest versions.
- Mutter and GNOME settings daemon used in Pantheon now defaults to 3.38.
- `elementary-dpms-helper` has been removed from nixpkgs.
- `elementary-settings-daemon` no longer points to ubuntu's patched g-s-d but elementary's own settings daemon.
- `elementary-tasks`, `wingpanel-indicator-a11y` and `switchboard-plug-wacom` are packaged.
- `services.touchegg` option is created and enabled by default for Pantheon gestures control.
- The default mail application has been changed from `geary` to `elementary-mail`.
- Upstream translations for all Pantheon components are now correctly loaded and displayed.

###### Known issues

- [Downstream known issues](https://github.com/NixOS/nixpkgs/projects/21).
- [Upstream known issues](https://github.com/orgs/elementary/projects/90).

###### How to test on NixOS

1. Clone the `NixOS/nixpkgs` repository and checkout to this PR, you can use the GitHub CLI tool `gh`.
```
$ gh repo clone NixOS/nixpkgs
$ cd nixpkgs
$ gh pr checkout 130380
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
  virtualisation.memorySize = 4096;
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

6. Test the upgrade and comment here if you find anything wrong.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130380
base-commit: 4ec195a9c1d17fcaf0d646644053b04dbd8f4080
