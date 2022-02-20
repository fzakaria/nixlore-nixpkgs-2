From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma Mobile Can Work With Pipewire Too.
Date: Sun, 20 Feb 2022 12:39:20 +0000
Message-ID: <161055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161055
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Option `services.xserver.desktopManager.plasma5.mobile.enable` enforces `hardware.pulseaudio.enable`, which in turn conflicts with `services.pipewire.pulse.enable`.

### Steps To Reproduce

Enable both `services.xserver.desktopManager.plasma5.mobile.enable` and `services.pipewire.pulse.enable`. Pipewire configuration is implied.

### Expected behavior

Normal rebuild.

### Screenshots

Not applicable.

### Additional context

Plasma Mobile works with Pipewire's Pulseaudio emulation just fine. I watched a couple hours of videos with EasyEffects and switched outputs with zero issues. 

I worked around the Pulseaudio enforcement by completely removing the requirement from `nixos/modules/services/x11/desktop-managers/plasma5.nix`.

The system is built from a configuration flake pointing to [my fork]( https://github.com/Obikawa/nixpkgs/tree/plasma-mobile-pipewire ).

### Notify maintainers

The configuration file does not list maintainers, so the notification goes to the author of the new options: @samueldr .

### Metadata

```console
[user@system:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.101, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos-22.05pre347947.689b76bcf36"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161055
