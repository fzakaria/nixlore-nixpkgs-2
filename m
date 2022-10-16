From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `displayManager.defaultSession` does nothing
Date: Sun, 16 Oct 2022 22:50:20 +0000
Message-ID: <196327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196327
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Despite setting `services.xserver.displayManager.defaultSession = "gnome";`, after a rebuild and a reboot

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.xserver.desktopManager.gnome.enable = true;`, `services.xserver.desktopManager.plasma5.enable = true;`, `services.xserver.displayManager.defaultSession = "gnome";`, and `services.xserver.displayManager.gdm.enable = true;` ([configuration.nix](https://gitlab.com/engmark/root/-/blob/26697d691b3ac8108f5a153d9a2090f0a9a4cfd3/configuration.nix))
2. Run `sudo nixos-rebuild switch`
3. Reboot
4. Click on a user in the GDM welcome screen
5. Click on the cogwheel to verify that the session default is set to KDE

### Expected behavior
"GNOME" should be selected as the default desktop.

### Notify maintainers
@hedning @jtojnar

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.05 (Quokka), 22.05.3655.be44bf672c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196327
