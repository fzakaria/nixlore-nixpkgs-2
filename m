From: "oceileachair" <oceileachair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell-pomodoro extension fails to register as a gnome-shell extension
Date: Sun, 01 Aug 2021 10:57:15 +0000
Message-ID: <132303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132303
X-GitHub-Login: oceileachair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Enabling the gnome-shell extension provided by `gnome-shell-pomodoro` fails, as can be seen in the output below.

```console
user@system:~$ gnome-extensions enable pomodoro@arun.codito.in
user@system:~$ gnome-extensions show pomodoro@arun.codito.in
pomodoro@arun.codito.in
  Name: Pomodoro
  Description: Desktop integration for Pomodoro application.
  Path: /run/current-system/sw/share/gnome-shell/extensions/pomodoro@arun.codito.in
  URL: https://gnomepomodoro.org
  State: ERROR
```

It specifically results in an error `ExtensionSystem.logExtensionError is not a function` that I found in the Extensions app (`gnome.gnome-shell-extensions`). See screenshot below.

Launching the standalone app also produces the same error, but sends it to the user as a desktop notification.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `pkgs.gnome.pomodoro` to `systemPackages` in `configuration.nix`.
1. Add `pkgs.gnome.gnome-shell-extensions` to `systemPackages` in `configuration.nix` for debugging.
1. Run `nixos-rebuild switch`.
1. Restart the machine (logging out of the current GNOME session and logging back in should also work).
1. Attempt to enable the extension by executing `gnome-extensions enable pomodoro@arun.codito.in`
1. Observe that the GNOME Pomodoro icon is not displayed in the topbar.
1. Verify that the output of `gnome-extensions info pomodoro@arun.codito.in` includes `State: ERROR`.
1. Open the Extensions application, click the dropdown beside _Pomodoro_, and notice the error message displayed (`ExtensionSystem.logExtensionError is not a function`).
1. Open the Pomodoro application for the first time in a GNOME session, and notice that it sends a notification to the user with the same error message (`ExtensionSystem.logExtensionError is not a function`).

### Expected behavior
- GNOME Pomodoro would be displayed in the topbar as an item on the right.
- The output of `gnome-extensions info pomodoro@arun.codito.in` should include `State: ENABLED` rather than `State: ERROR` after enabling the extension
- Opening the standalone GNOME Pomodoro application would not result in an error notification being sent to the user.

### Screenshots
Opening the Extensions app, this is the error we're presented with.

![image](https://user-images.githubusercontent.com/773673/127767578-e9f533d1-04e6-43ef-bd01-d1f3cdab5f1c.png)

This is the topbar item we expect to get (screenshot from an older version of GNOME, not mine):

![image](https://user-images.githubusercontent.com/773673/127767726-4e8f4173-ae25-4bf4-be6d-99e15f0127b2.png)


### Additional context
This appears to be a NixOS-specific bug. It has been reported in the project's repository also (https://github.com/gnome-pomodoro/gnome-pomodoro/issues/560) for NixOS 20.05, but I could not find a corresponding issue in this tracker.

I can confirm that this package works as expected on at least one other distribution which officially packages it (Fedora 34). They appear to be tracking upstream without adding any patches (see: https://koji.fedoraproject.org/koji/buildinfo?buildID=1732504)

### Notify maintainers
There doesn't appear to be a maintainer specified; pinging the person who co-committed the last change to bump version.
@jonringer 

### Metadata

My system is built using flakes; providing the output of both `nix flake metadata` in my nixfiles directory, as well as the `nix-info` output requested.

```console
user@system:~/nixfiles$ nix flake metadata
warning: Git tree '/home/osslate/nixfiles' is dirty
Resolved URL:  git+file:///home/osslate/nixfiles
Locked URL:    git+file:///home/osslate/nixfiles
Description:   An example NixOS configuration
Path:          /nix/store/16ldn2h7624b9zhb33ygcfnb9835fqbd-source
Last modified: 2021-07-26 22:01:54
Inputs:
├───home-manager: github:nix-community/home-manager/7f976da06840c268cc291a021bab7532b923713c
│   └───nixpkgs: github:NixOS/nixpkgs/bc3416a2dddd3c7a2a3182373c392292ed8e22b6
├───nixpkgs: github:nixos/nixpkgs/8ecc61c91a596df7d3293603a9c2384190c1b89a
├───nur: github:nix-community/NUR/0e5c685de2928b80ae1033889e3e5b89e15903e2
└───rust-overlay: github:oxalica/rust-overlay/3e4e7df9388e8635de6b66ff2883bfb7d5afcd6e
    ├───flake-utils: github:numtide/flake-utils/5466c5bbece17adaab2d82fae80b46e807611bf3
    └───nixpkgs: github:nixos/nixpkgs/54c1e44240d8a527a8f4892608c4bce5440c3ecb
```

```console
user@system:~$ nix-shell -p nix-info --run "nix-info -m"           
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/lp90qhw19dcp79cnlicjg09llgh7dzsz-bash-interactive-4.4-p23-dev
copying path '/nix/store/lp90qhw19dcp79cnlicjg09llgh7dzsz-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11.20210727.8ecc61c (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"nixos-21.11pre297796.e1f8852faac"`
 - channels(osslate): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
  - gnome.pomodoro
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132303
