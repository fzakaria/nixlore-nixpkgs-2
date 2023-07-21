From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setxkblayout can't load el layout after xorg update
Date: Fri, 21 Jul 2023 14:21:18 +0000
Message-ID: <244676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244676
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
setxkbmap  -v 10 -layout gb,el
Setting verbose level to 10
locale is C
Warning! Multiple definitions of keyboard layout
         Using command line, ignoring X server
Trying to load rules file ./rules/evdev...
Trying to load rules file /nix/store/3p1sx59ny9qs6hbk298pgja0fvb4zcsa-setxkbmap-1.3.4/share/X11/xkb/rules/evdev...
Success.
Applied rules from evdev:
rules:      evdev
model:      pc104
layout:     gb,el
options:    terminate:ctrl_alt_bksp
Trying to build keymap using the following components:
keycodes:   evdev+aliases(qwerty)
types:      complete
compat:     complete
symbols:    pc+gb+el:2+inet(evdev)+terminate(ctrl_alt_bksp)
geometry:   pc(pc104)
Error loading new keyboard description
```

### Expected behavior
should load the layout and control should toggle between them

### Additional context
```
nixos-version
23.11.20230720.5df4d78 (Tapir)
```
includes both https://github.com/NixOS/nixpkgs/pull/241220 and https://github.com/NixOS/nixpkgs/pull/244174

See also 
https://github.com/NixOS/nixpkgs/pull/244174

I did a nixos-switch and rebooted before trying it.

### Notify maintainers

@NickCao

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244676
