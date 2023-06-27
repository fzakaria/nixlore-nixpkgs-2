From: "gmessow-cxomni" <gmessow-cxomni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package layan-kde sddm theme does not work in a non-KDE install
Date: Tue, 27 Jun 2023 08:12:03 +0000
Message-ID: <240071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240071
X-GitHub-Login: gmessow-cxomni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using sddm as display manager and i3 as window manager. I tried using layan-kde, but it throws errors like these:

`"org.plasma.core" is not installed.`
`"org.plasma.extra" is not installed.`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use this configuration snippet:
```
    desktopManager = {
      xterm.enable = false;
    };

    displayManager = {
      sddm.enable = true;
      sddm.theme = "Layan";
      defaultSession = "none+i3";
    };

    windowManager.i3 = {
      enable = true;
    };
```
3. Add layan-kde to your `environment.systemPackages` list
4. nixos-rebuild switch
5. Logout (or maybe restart)

### Expected behavior
The Layan sddm theme should work without error messages

### Additional context
My assumption is, that layan-kde is missing necessary dependencies in its derivation. I didn't test if it works in a pure KDE Plasma Desktop.

### Notify maintainers

@romildo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.05 (Stoat), 23.05.20230625.35130d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - channels(gernot): `"nixpkgs-23.05"`
 - nixpkgs: `/home/gernot/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240071
