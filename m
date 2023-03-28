From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesa 23 breaks gdm on my Intel laptop
Date: Tue, 28 Mar 2023 09:00:21 +0000
Message-ID: <223535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223535
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The laptop screen freezes with the current contents (systemd startup messages) at the point `display-manager.service` starts. Nothing else visible happens.

I can switch VT's back to text consoles, switching back to VT7 again just freezes the display. All the normal processes seem to be running, but they don't draw anything. I'm using gnome and wayland.

### Steps to reproduce

Updated to today's `-unstable` (4361ba)

Booted previous system generation, was working again.

With some excellent help on Matrix from @K900, I have confirmed that:
 * building from previous branch revision (5f9d1b) and switching (no reboot) makes gdm work again.
 * building from current revision (4361ba) with `hardware.opengl.mesaPackage = pkgs.mesa_22` also works.
 * building from the previous revision with that line fails to evaluate, because the multi-version package change isn't there yet.

So #217883 / #223238 are clearly implicated.

K900 suggested raising this as an upstream Mesa bug. I had some issues registering there, but may try again later and will add a link here in case
 
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05pre468261.4361baa782d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(dan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

bits of relevant config:

``` nix
  services.xserver.enable = true;
  services.xserver.videoDrivers = [ "displaylink" "modesetting" ];
  services.xserver.desktopManager.gnome.enable = true;
  services.xserver.displayManager.defaultSession = "gnome";
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.displayManager.gdm.wayland = true;
```

note that the displaylink driver is not in use (no device connected) at this point, it's all on the internal display only.

Hardware is a Dell XPS 13 9360

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223535
