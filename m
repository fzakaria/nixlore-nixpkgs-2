From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setting xorg keyboard layout doesn't work anymore with linux latest kernel 5.12
Date: Thu, 10 Jun 2021 00:05:12 +0000
Message-ID: <126423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126423
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Alright so this one is a bit weird. I just bisected the issue in my personal configuration to [this commit](https://github.com/alarsyo/nixos-config/commit/78b7e86ee4c9766b55ec01311cb9631ee5035bc2), so I'm pretty sure it's indeed some kernel behavior that's changed in between the 5.10 LTS and 5.12 (the commit switches my configuration to 5.12).

Basically setting `services.xserver.layout` doesn't take effect anymore. Typing `setxkbmap -query` or `setxkbmap -print` does show the layout I've picked, but it's evident when typing that my current keyboard is still in default QWERTY US layout.

Honestly I don't think this is a NixOS bug, just a weird interaction between more recent kernels and the Xorg device layout settings, but I had no idea of where to complain about this other than here.

I'm guessing the problem has to do with the keyboard being loaded as a device later, after the layout configuration has already been set; I've often had problems with keyboards that were just plugged in and defaulted to the qwerty us layout even though all other keyboards on the machine were set to another layout.

Any clue on how I might bisect the Linux kernel to the exact commit that changed this behavior on my NixOS config?

**To Reproduce**

Steps to reproduce the behavior:
1. set `boot.kernelPackages = pkgs.linuxPackages_latest;`
2. reboot
3. use your keyboard, it defaults to QWERTY US even with `services.xserver.layout = "fr";` set for example
4. typing `setxkbmap -query` does show the correct layout selected though:
   ```
   rules:      evdev
   model:      pc104
   layout:     fr
   options:    terminate:ctrl_alt_bksp
   ```

**Expected behavior**

The keyboard uses the selected layout

**Additional context**

I'm using `sddm` and `i3wm`, though I could also reproduce the problem with the default `gdm`.


**Metadata**

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.4, NixOS, 21.05.20210604.aa57635 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05beta555.d25ea6a0d2a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126423
