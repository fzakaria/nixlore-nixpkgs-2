From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'nix search nixpkgs qtile' displays the wrong version and description
Date: Wed, 25 Aug 2021 01:18:05 +0000
Message-ID: <135613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135613
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After running `nix search nixpkgs qtile`, the command shows the correct package but with the wrong version and description.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix search nixpkgs qtile`
2. Observe the reported version being `3.9.6-env` and description being "A high-level dynamically-typed programming language"

### Expected behavior
The version reported should state `0.18.0`, and the description should read "A small, flexible, scriptable tiling window manager written in Python", as per [the current version on master](https://github.com/nixos/nixpkgs/blob/master/pkgs/applications/window-managers/qtile/default.nix)

### Screenshots
![image](https://user-images.githubusercontent.com/22727114/130709794-4e5c7ed1-f968-405e-9a06-50e79275e437.png)


### Additional context
It appears that the Qtile search has taken on the version and description of the Python version it depends on, as opposed to the items defined in the nix file.

### Notify maintainers
@jonringer 
@kamilchm 

### Metadata

```console
[infinidoge@Infini-DESKTOP:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(infinidoge): `"nixos-21.11pre310725.870959c7fb3"`
 - channels(root): `"nixos-21.11pre310725.870959c7fb3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135613
