From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?KDE_doesn=E2=80=99t_render_many_of_the_nerd-font_glyphs?=
Date: Wed, 19 Jul 2023 06:12:33 +0000
Message-ID: <244281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244281
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I’m on NixOS 23.05 and found a strange issue where KDE (QT?) based apps don’t display many nerd-font glyphs properly, e.g. those suggested in the [starship manual](https://starship.rs/config/#prompt). It’s only in KDE/QT apps, and only on NixOS (KDE Neon / Kubuntu work fine)

The font I use is “MesloLGSDS Newd Front Mono”

Chrome displays them just fine as you can see below (at least I do)
```
💨🕙💦🦬🍞✨🦕🐋🔮🇬️🌱
```

GTK-based app have no issues as well. Here is **tilix** terminal for example:
![image](https://github.com/NixOS/nixpkgs/assets/58201/a0fc16f9-e15a-4640-9852-c52897609154)

But KDE/QT based stuff struggles. Here is how I see it in the **konsole** (Note the rectangles instead of glyphs)
![image](https://github.com/NixOS/nixpkgs/assets/58201/5586044c-e131-4496-b448-9f0bfb4d4ce2)

I looks like NixOS-specific issue because it all works just fine in KDE-neon running in Virtualbox (KDE 5.27 on Wayland):
![image](https://github.com/NixOS/nixpkgs/assets/58201/fcdeb63d-abb9-416a-a1ea-c3a7dff01d5b)

Same issue happens with **kate** as well as any QT app (Dolphin, klipper, etc.)
![image](https://github.com/NixOS/nixpkgs/assets/58201/5b8b656f-9f6e-4610-97e1-d090acb9c3c9)

All I do in confugration.nix is

```nix
services.xserver.displayManager.defaultSession = "plasmawayland";
services.xserver.desktopManager.plasma5.enable = true;
```

### Notify maintainers
CC @ttuegel  @nyanloutre 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.1622.c99004f75fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244281
