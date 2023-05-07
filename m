From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.libinput configuration never written in /etc/X11/xorg.conf.d/40-libinput.conf
Date: Sun, 07 May 2023 22:07:36 +0000
Message-ID: <230581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230581
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

40-libinput.conf file is never generated using the current services.xserver.libinput configuration
Always is pointing to pkgs.xorg.xf86inputlibinput.out + "/share/" + cfgPath;
See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/hardware/libinput.nix#L280

### Steps To Reproduce
Steps to reproduce the behavior:
1. services.xserver.libinput.enable = true;
2. Configure services.xserver.libinput.touchpad or services.xserver.libinput.mouse using https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=libinput. as reference
3. sudo nixos-rebuild switch
4. No changes are written in /etc/X11/xorg.conf.d/40-libinput.conf

### Expected behavior
Current services.xserver.libinput configuration written in /etc/X11/xorg.conf.d/40-libinput.conf after sudo nixos-rebuild switch

### Additional context
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/hardware/synaptics.nix#L171
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/x11/xserver.nix#L665
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.110, NixOS, 22.11 (Raccoon), 22.11.4072.adc7c6f1bba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230581
