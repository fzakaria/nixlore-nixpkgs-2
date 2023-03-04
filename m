From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: limit autorandr udev rule spamming
Date: Sat, 04 Mar 2023 17:45:36 +0000
Message-ID: <219535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219535
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I plug my laptop on my USB-C hub with two displays (displayport & HDMI), `autorandr` is called multiple times in a few seconds and the X11 server freezes.

### Steps To Reproduce

This is the hard part, I can only describe my current hardware configuration:
- a framework gen2 laptop
- [a USB-C kvm](https://i-tec.pro/en/produkt/c31dualkvmdockpd-2/)
- [a Samsung monitor (C32F391FWU)](https://displaysolutions.samsung.com/monitor/detail/1039/C32F391)
- [ a Dell monitor (U2421HE)](https://www.dell.com/ae/business/p/dell-u2421he-monitor/pd)

And the NixOS flake I am using (hepao host):
https://github.com/gautaz/phoenix

### Expected behavior
`autorandr` should only be called once the burst of udev DRM events is finished.

For instance, here is a log (same `udev` rule but custom script which replaces the `autorandr` call) of the udev DRM change events that occur when I plug the USB-C KVM:
```
________________________________________________
Sat Mar  4 17:48:21 CET 2023
________________________________________________
Sat Mar  4 17:48:21 CET 2023
________________________________________________
Sat Mar  4 17:48:21 CET 2023
________________________________________________
Sat Mar  4 17:48:21 CET 2023
________________________________________________
Sat Mar  4 17:48:31 CET 2023
```

`autorandr` starts to apply the new displays settings and the freeze seems to occur after this last `udev` event but it is hard to be sure...

### Screenshots
N/A
X11 is frozen.
In fact it is even worse, it seems the whole system is frozen (and also the CPU fan noise increases).

### Additional context
I cannot reproduce the issue when I run manually `autorandr` (without the `udev` rule). 

### Notify maintainers
@Alexnortung 
@pennae 

### Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05.20230225.58f7e4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219535
