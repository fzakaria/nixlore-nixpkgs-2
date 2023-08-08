From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use a different xdg desktop portal with hyprland
Date: Tue, 08 Aug 2023 15:16:56 +0000
Message-ID: <247952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247952
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting `programs.hyprland.portalPackage` to a pkg that isn't `xdg-desktop-portal-hyprland` causes the following error when applying the Nixos configuration:

```
error: function 'anonymous lambda' called with unexpected argument 'hyprland-share-picker'
```

This seems to be caused by this override: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/hyprland.nix#L9-L13

### Steps To Reproduce
Steps to reproduce the behavior:

Set the following in your Nixos Configuration, using the unstable channel:

```nix
programs.hyprland = {
  enable = true;   
  portalPackage = pkgs.xdg-desktop-portal-wlr;
};
```

### Expected behavior

The specified package, `xdg-desktop-portal-wlr`, is used as xdg portal and the nixos configuration switch completes successfully.

### Additional context

I looked into doing this because the default portal for hyprland does not work anymore with screen sharing a window or region, and only works with a full screen. This stopped working when I switched from 23.05 to unstable. [I reported this issue upstream](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/74) but I am unable to use a different portal due to this Nix issue.

I guess it would also be good to understand if that screen share problem is a Nix problem and not an upstream one.

### Notify maintainers

I think @fufexan maintains hyperland on Nix.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.11 (Tapir), 23.11pre511168.5a8e9243812b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"home-manager, nixos"`
 - channels(fazo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247952
