From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The option `environment.sessionVariables.GIO_EXTRA_MODULES' has conflicting definition values
Date: Wed, 28 Dec 2022 01:56:58 +0000
Message-ID: <208044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208044
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

1. nixo-rebuild of NixOS with GNOME

### Build log

```
error: The option `environment.sessionVariables.GIO_EXTRA_MODULES' has conflicting definition values:
       - In `/home/fabian/Development/Open/nixpkgs/main/nixos/modules/services/desktops/gvfs.nix':
           [
             "/nix/store/px0ixv40g0dsqj3z915yk744573vy376-gvfs-1.50.2/lib/gio/modules"
           ]
       - In `/home/fabian/Development/Open/nixpkgs/main/nixos/modules/services/desktops/gnome/glib-networking.nix':
           [
             "/nix/store/hl7fwa8aqp5dwnh2vzimjx88kkqfna6z-glib-networking-2.74.0/lib/gio/modules"
           ]
```

### Additional context

Known workaround: reverting 579f230b0a0e00427c038a8b5948aff5ee082f3b ( #201427 ) 

### Notify maintainers

@figsoda

@jtojnar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.15-hardened1, NixOS, 23.05 (Stoat), 23.05.git.f329e1eb40e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos, nixos-small"`
 - channels(fabian): `"home-manager, nixos-19.03-19.03, nixos-19.09-19.09, nixos-20.03-20.03, nixos-20.09-20.09, nixos-21.05-21.05, nixos-21.11-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208044
