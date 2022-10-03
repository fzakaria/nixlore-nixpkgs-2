From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Podman API Service fails to start
Date: Mon, 03 Oct 2022 02:36:09 +0000
Message-ID: <194155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194155
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The podman systemd user service fails to start with the error `Failed to locate executable podman: No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set the NixOS config option `virtualisation.podman.enable = true;`
2. Rebuild
3. Log in to a normal user account and run `systemctl --user start podman`
4. Run `systemctl --user status podman`

### Expected behavior
The podman API service to start successfully.

### Additional context
I am running a ZFS system, and have added `virtualisation.podman.extraPackages = [ pkgs.zfs ];` to my system config.

My user graphical login is via `sx`, and my user profile is using a flake-based `home-manager` config.

### Notify maintainers
@NixOS/podman 

### Metadata
(Note: I am using flake-based configurations for system and user profiles, so the channels below are not in use.)
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.05 (Quokka), 22.05.20220929.13cbe53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194155
