From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Super+L doesn't lock screen in LightDM
Date: Tue, 23 Nov 2021 08:26:14 +0000
Message-ID: <147102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147102
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Pressing Super+L does nothing after swapping out `services.xserver.displayManager.gdm.enable = true;` for `services.xserver.displayManager.lightdm.enable = true;`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.xserver.displayManager.lightdm.enable = true;` and `services.xserver.desktopManager.gnome.enable = true;`
2. Rebuild
3. Log in
4. Press Super+L

### Expected behavior
The screen should lock, in the same way as when [running `dm-tool lock`](https://askubuntu.com/a/1301860/10371) (which works but takes 10+ seconds to load the login screen on a desktop PC).

### Additional context
When logging in, GNOME pops up a message saying something to the effect of "screen locking requires the GNOME Display Manager". I've no idea why, since the shortcut is configured and the locking tool is installed.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.05.4255.d5b65f812cd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4255.d5b65f812cd, home-manager-21.05"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147102
