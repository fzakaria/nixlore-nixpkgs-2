From: "CharlesHD" <CharlesHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Stumpwm] Cannot load-modules anymore
Date: Sat, 29 Apr 2023 20:03:38 +0000
Message-ID: <228980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228980
X-GitHub-Login: CharlesHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since #208198 PM stumpwm is now up to date but I have an issue in stumpwm module loading. SBCL will return the a package conflict error between packages "CLOSER-COMMON-LISP" and "DYNAMIC-MXINS"

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `windowManager.stumpwm.enable = true;` to your `/etc/nixos/configuration.nix file`
2. Download stumpwm contrib modules in an appropriate directory `git clone https://github.com/stumpwm/stumpwm-contrib.git ~/.stumpwm.d/modules`
3. Create a minimal `~/.config/stumpwm/config` file:
```lisp
(init-load-path "/path/to/home/.stumpwm.d/modules") ;; put the correct path to where you cloned stumpwm contrib
(load-module "battery-portable") ;; this is the line causing an issue
```
4. Either reboot using stumpwm or refresh the stumpwm config using `reloadrc` command (by default keystrokes are: `CTRL-t ; loadrc Enter`)

### Expected behavior
Modules are loaded as expected

### Metadata
Results of `nix-shell -p nix-info --run "nix-info -m"`:
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.313, NixOS, 23.05 (Stoat), 23.05pre478022.d6b863fd9b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(charleshd): `"home-manager, nixpkgs-23.05pre476152.2362848adf8"`
 - channels(root): `"nixos-23.05pre478022.d6b863fd9b7, nixpkgs-23.05pre476152.2362848adf8"`
 - nixpkgs: `/home/charleshd/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228980
