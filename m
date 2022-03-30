From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xwayland apps on plasma wayland don't do layout switching while pressing caps_lock
Date: Wed, 30 Mar 2022 11:06:38 +0000
Message-ID: <166404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166404
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've configured to switch keyboard layouts in plasma's settings with "Caps Lock (while pressed), Alt+Caps Lock for the original Caps Lock action". This has been working well with x11, but since switching to using plasma on wayland I've noticed that now this behavior is broken for xwayland apps. If I switch the layout manually, that'll work for xwayland apps and if I'm using a native wayland app, the caps lock behavior works there. 

### Steps To Reproduce
1. Configure at least two different keyboard layouts to use. In my case, this is set via:  
```
services.xserver = {
  enable = true;
  layout = "gb,de";
  displayManager.sddm.enable = true;
  desktopManager.plasma5.enable = true;
};
```
2. Set [Hardware] Input Devices -> Keyboard -> advanced -> configure keyboard options and switching to another layout -> Caps Lock (while pressed)[...]
3. open an xwayland app, such as slack
4. type for example `Caps+;`

### Expected behavior
with my configured layouts, this should type `ö`, but it actually types `;`

### Additional context
this works correctly with native wayland applications, as I mentioned.
Also, I just realized that until a second ago I also had `services.xserver.xkbOptions = "eurosign:e,grp:caps_switch";` in my system configuration, but this didn't seem to apply anyway when using a wayland session, as confirmed with `setxkbmap -print -verbose 10`

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.30, NixOS, 22.05 (Quokka), 22.05.20220327.ce8cbe3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-21.11pre323790.5f0194220f2"`
 - nixpkgs: `/nix/store/g1562lf0ibiwj5d2ahz2prxy6dsxim7r-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166404
