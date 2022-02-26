From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpra start fails with "parse_vt_settings: Cannot open /dev/tty0 (Permission denied)"
Date: Sat, 26 Feb 2022 14:00:53 +0000
Message-ID: <161975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161975
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running "xpra start --daemon=no" fails with this message:

```
2022-02-26 08:56:26,131 cannot use uinput for virtual devices:
2022-02-26 08:56:26,131  [Errno 13] Failed to open the uinput device: Permission denied
_XSERVTransSocketUNIXCreateListener: ...SocketCreateListener() failed
_XSERVTransMakeAllCOTSServerListeners: server already running

X.Org X Server 1.20.13
X Protocol Version 11, Revision 0
Build Operating System: Nix 
Current Operating System: Linux earth 5.10.95 #1-NixOS SMP Sat Jan 29 09:26:11 UTC 2022 x86_64
Kernel command line: initrd=\efi\nixos\9vzdn9vsrz5b4rphky4s7v1p2i72nad7-initrd-linux-5.10.95-initrd.efi init=/nix/store/a862fx7svgxbs1yngxhl8c4h2284jz95-nixos-system-earth-21.11.335733.f6ddd55d5f9/init loglevel=4
Build Date: 29 July 2021  06:48:50PM
 
Current version of pixman: 0.38.4
	Before reporting problems, check http://wiki.x.org
	to make sure that you have the latest version.
Markers: (--) probed, (**) from config file, (==) default setting,
	(++) from command line, (!!) notice, (II) informational,
	(WW) warning, (EE) error, (NI) not implemented, (??) unknown.
(++) Log file: "/run/user/1000/xpra/S2631240/Xorg.log", Time: Sat Feb 26 08:56:26 2022
(==) Using system config directory "/nix/store/4rivhhg2ndfj26d11zr1q61grwh3yzn8-xorg-server-1.20.13/share/X11/xorg.conf.d"
(EE) 
Fatal server error:
(EE) parse_vt_settings: Cannot open /dev/tty0 (Permission denied)
(EE) 
(EE) 
Please consult the The X.Org Foundation support 
	 at http://wiki.x.org
 for help. 
(EE) Please also check the log file at "/run/user/1000/xpra/S2631240/Xorg.log" for additional information.
(EE) 
(EE) Server terminated with error (1). Closing log file.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `xpra start --daemon=no`

### Expected behavior
xpra should work.

### Notify maintainers
@numinit @mvnetbiz @offlinehacker 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info
copying path '/nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.95, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(ksongnichols): `"nixpkgs-20.09pre224406.5f14d99efed"`
 - channels(sbaugh): `"nixpkgs-22.05pre355202.b66b39216b1"`
 - channels(root): `"nixos-21.11.335733.f6ddd55d5f9, nixos-unstable-22.05pre350838.554d2d8aa25"`
 - nixpkgs: `/home/sbaugh/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161975
