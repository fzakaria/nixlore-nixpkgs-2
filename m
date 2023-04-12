From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upgrading 22.11 -> 23.05 removes everything from `/sys/class/backlight`
Date: Wed, 12 Apr 2023 15:23:39 +0000
Message-ID: <225902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225902
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I cannot change the brightness of my laptop screen (lenovo thinkpad p14s) after upgrading to 23.05

### Steps To Reproduce
Steps to reproduce the behavior:
1. buy thinkpad p14s
2. install https://git.sr.ht/~mangoiv/dotfiles Rev bc5d66b2c6ee0a2d3d9bbc462ad791c70b8eba5b
3. try out `brightnessctl` or `illum`

### Expected behavior
either of `brightnessctl` or `illum` or whatever allow to change brightness

### Additional context
Brightnessctl only shows `leds`

I checked on gnome wayland as well, it's not the fault of the program, seems it really stopped working fundamentally.
```
Available devices:
Device 'platform::mute' of class 'leds':
	Current brightness: 0 (0%)
	Max brightness: 1

Device 'tpacpi::power' of class 'leds':
	Current brightness: 0 (0%)
	Max brightness: 255

Device 'input0::scrolllock' of class 'leds':
	Current brightness: 0 (0%)
	Max brightness: 1

Device 'input0::capslock' of class 'leds':
	Current brightness: 0 (0%)
	Max brightness: 1

Device 'tpacpi::lid_logo_dot' of class 'leds':
	Current brightness: 0 (0%)
	Max brightness: 255

Device 'tpacpi::standby' of class 'leds':
	Current brightness: 0 (0%)
	Max brightness: 255

Device 'input0::numlock' of class 'leds':
	Current brightness: 0 (0%)
	Max brightness: 1

Device 'tpacpi::thinkvantage' of class 'leds':
	Current brightness: 0 (0%)
	Max brightness: 255

Device 'tpacpi::kbd_backlight' of class 'leds':
	Current brightness: 0 (0%)
	Max brightness: 2

Device 'platform::micmute' of class 'leds':
	Current brightness: 0 (0%)
	Max brightness: 1

```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.9-zen1, NixOS, 23.05 (Stoat), 23.05.20230411.3fb8eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.14.0pre20230128_792d83f`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225902
