From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OsAbort in Xorg with nvidia driver and hybrid graphics (21.11)
Date: Fri, 13 May 2022 02:15:24 +0000
Message-ID: <172791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172791
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading from 21.05 to 21.11, Xorg crashes after logging in with lightdm when using the nvidia driver.

This happens regardless of session (i3, xterm, i3+xterm), hardware.nvidia.package (default or beta), and whether or not prime.sync is enabled. The problem only goes away if I unset services.xserver.videoDrivers (which results in the modesetting driver), or switch to Discrete Graphics mode in firmware setup (which breaks the ability to dim my backlight). I can also do both, which results in the nouveau driver, but that’s too slow for my needs.

* [`journalctl -o cat -rg '\(X\) of user 0 dumped core'`](https://github.com/NixOS/nixpkgs/files/8683530/syslog.txt)
* [X.0.log](https://github.com/NixOS/nixpkgs/files/8683528/X.0.log)

```
#0  0x00007f3172463bda raise (libc.so.6 + 0x3bbda)
#1  0x00007f317244e533 abort (libc.so.6 + 0x26533)
#2  0x00000000005a626a OsAbort (Xorg + 0x1a626a)
#3  0x00000000005aba23 AbortServer (Xorg + 0x1aba23)
#4  0x00000000005ac776 FatalError (Xorg + 0x1ac776)
#5  0x00000000005a354c OsSigHandler (Xorg + 0x1a354c)
#6  0x00007f317260fee0 n/a (libpthread.so.0 + 0x12ee0)
```

### Additional context
* ThinkPad X1 Extreme Gen2 (20QV) with firmware in Hybrid Graphics mode
* 00:02.0 VGA compatible controller [0300]: Intel Corporation CoffeeLake-H GT2 [UHD Graphics 630] [8086:3e9b]
* 01:00.0 VGA compatible controller [0300]: NVIDIA Corporation TU117M [GeForce GTX 1650 Mobile / Max-Q] [10de:1f91] (rev a1)

### Notify maintainers
(not sure who maintains the nvidia or xorg modules, maybe @lovesegfault or @Artturin might know?)

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.113, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337467.aa2f845096f, nixos-20.03-20.03.3330.1db42b7fe38, nixos-20.09-20.09.4407.1c1f5649bb9, nixos-21.05-21.05.4726.530a53dcbc9, nixos-21.11-21.11.337467.aa2f845096f, nixos-hardware, nixos-unstable-22.05pre376824.41ff747f882"`
 - channels(delan): `"home-manager-21.11, home-manager-20.03-20.03, home-manager-20.09-20.09, home-manager-21.05-21.05, home-manager-21.11-21.11, home-manager-unstable, release-20.03.tar.gz-20.03, release-20.09.tar.gz-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172791
